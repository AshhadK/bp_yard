import 'dart:async';
// import 'package:android_path_provider/android_path_provider.dart';
import 'package:demo_project/excel.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demo_project/widget/box_shadow_widget.dart';
import 'package:demo_project/widget/my_scaffold_widget.dart';
import 'package:intl/intl.dart';
import 'set_bp.dart';

DateTime currentDateTime = DateTime.now();

class ReadingsList extends StatefulWidget {
  const ReadingsList({super.key});

  @override
  State<ReadingsList> createState() => _ReadingsListState();
}

class _ReadingsListState extends State<ReadingsList> {
  List<Map<String, dynamic>> bpReadings = [];
  List<Map<String, dynamic>> deletedEntries = [];
  String completeDateAndTime = "";
  double systolicAverage = 0.0;
  double diastolicAverage = 0.0;
  bool showReadings = false;
  bool loading = false;
  double value = 0;
  Timer? _timer;
  List<String> list = <String>['Dadda', 'Ammi'];
  String selectedValue = 'Dadda';

  String selectedMonth = DateFormat('MMMM').format(currentDateTime);
  String selectedCollection = "";
  DateTime startDateTime = DateTime(2024, 3);
  final List<String> months = [];
  DateFormat monthFormat = DateFormat('MMMM');

  @override
  void initState() {
    super.initState();
    for (DateTime date = startDateTime;
        date.isBefore(currentDateTime) ||
            (date.month == currentDateTime.month &&
                date.year == currentDateTime.year);
        date = DateTime(date.year, date.month + 1)) {
      String month = monthFormat.format(date);
      months.add(month);
    }
    fetchData();

    delay();
  }

  @override
  void dispose() {
    _stopTimer();
    super.dispose();
  }

  void _onMonthSelected(String month) {
    setState(() {
      selectedMonth = month;
      selectedCollection = selectedValue == 'Dadda'
          ? selectedCollection = "readings$month"
          : "readings$selectedValue$month";
    });
    fetchData();
  }

  void _startTimer() {
    if (_timer != null) {
      return; // Timer is already running
    }
    _timer = Timer.periodic(const Duration(milliseconds: 500), (timer) {
      setState(() {
        loading = true;
        value += 0.3;
        if (value >= 1) {
          loading = false;
          _stopTimer();
        }
      });
    });
  }

  Future<void> _stopTimer() async {
    ImportData().importData(selectedValue);
    // var downloadsPath = await AndroidPathProvider.downloadsPath;
    if (mounted) {
      final snackBar = SnackBar(
        content: Text(
          'File Exported to ',
          style: const TextStyle(
              color: Colors.purple, fontWeight: FontWeight.bold, fontSize: 12),
        ),
        backgroundColor: Colors.white,
        duration: const Duration(
            seconds: 2), // Ensure the snack bar disappears after 2 seconds
      );

      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }

    _timer?.cancel();
    _timer = null;
  }

  void delay() {
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        showReadings = true;
      });
    });
  }

  void fetchData() async {
    try {
      if (selectedValue == 'Dadda') {
        selectedCollection = "readings$selectedMonth";
      } else {
        selectedCollection = "readings$selectedValue$selectedMonth";
      }
      QuerySnapshot<Map<String, dynamic>> querySnapshot =
          await FirebaseFirestore.instance
              .collection(selectedCollection)
              .orderBy("date", descending: true)
              .get();

      List<Map<String, dynamic>> data =
          []; // Temporary list to hold fetched data

      for (var docSnapshot in querySnapshot.docs) {
        data.add(docSnapshot.data());
      }

      // Update state after collecting all data
      if (mounted) {
        setState(() {
          bpReadings = List.from(data);
        });
        calculateAverages();
      }
    } catch (e) {
      print("Error completing: $e");
    }
  }

  void calculateAverages() {
    double totalSystolic = 0.0;
    double totalDiastolic = 0.0;

    for (var reading in bpReadings) {
      totalSystolic += reading["systolic"];
      totalDiastolic += reading["diastolic"];
    }

    if (bpReadings.isEmpty) {
      systolicAverage = 0;
      diastolicAverage = 0;
    } else {
      systolicAverage = totalSystolic / bpReadings.length;
      diastolicAverage = totalDiastolic / bpReadings.length;
    }
  }

  void showSnackBarForAllDeletedValues(
      BuildContext context, List<Map<String, dynamic>> deletedDataList) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    final snackBar = SnackBar(
      content: const Text(
        'Entries Deleted',
        style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.white,
      action: SnackBarAction(
        label: 'Undo',
        textColor: Colors.black,
        onPressed: () {
          // Undo the deletion locally for all entries
          setState(() {
            bpReadings.addAll(deletedDataList);
          });
          // Reinsert all deleted data back into Firestore
          deletedDataList.forEach((deletedData) {
            reinsertData(deletedData);
          });
        },
      ),
    );

    scaffoldMessenger.showSnackBar(snackBar);

    Timer(const Duration(seconds: 3), () {
      scaffoldMessenger.hideCurrentSnackBar();
    });
  }

  void showSnackBarForSingleDeletedValue(
      BuildContext context, int index, Map<String, dynamic> deletedData) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);

    final snackBar = SnackBar(
      content: const Text(
        'Reading Deleted',
        style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.white,
      action: SnackBarAction(
        label: 'Undo',
        textColor: Colors.black,
        onPressed: () {
          // Undo the deletion locally
          setState(() {
            bpReadings.insert(index, deletedData);
          });
          // Reinsert the deleted data back into Firestore
          reinsertData(deletedData);
        },
      ),
    );

    scaffoldMessenger.showSnackBar(snackBar);

    Timer(const Duration(seconds: 3), () {
      scaffoldMessenger.hideCurrentSnackBar();
    });
  }

  void deleteAllEntries(BuildContext context) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    List<Map<String, dynamic>> deletedDataList = [];

    FirebaseFirestore.instance
        .collection(selectedCollection)
        .get()
        .then((querySnapshot) {
      querySnapshot.docs.forEach((doc) {
        // Store the data of each deleted entry temporarily
        Map<String, dynamic> deletedData = doc.data();
        deletedDataList.add(deletedData);

        // Delete the document from Firestore
        doc.reference.delete();
      });
    }).then((_) {
      // Show a Snackbar with an option to undo the deletion
      showSnackBarForAllDeletedValues(context, deletedDataList);
      Timer(const Duration(seconds: 3), () {
        scaffoldMessenger.hideCurrentSnackBar();
      });
      setState(() {
        systolicAverage = 0.0;
        diastolicAverage = 0.0;
      });
      fetchData();
      print("All entries deleted successfully");
    }).catchError((error) {
      print("Failed to delete entries: $error");
    });
  }

  void deleteEntries(BuildContext context, int index) {
    if (index >= 0 && index < bpReadings.length) {
      FirebaseFirestore.instance
          .collection(selectedCollection)
          .orderBy("date", descending: true)
          .get()
          .then((querySnapshot) {
        if (querySnapshot.size > index) {
          var documentToDelete = querySnapshot.docs[index];
          documentToDelete.reference.delete().then((_) {
            // Firestore deletion successful, now update local state and show Snackbar
            var deletedData = bpReadings[index];
            setState(() {
              bpReadings.removeAt(index);
            });
            showSnackBarForSingleDeletedValue(context, index, deletedData);
          }).catchError((error) {
            // Error occurred during Firestore deletion
            print("Failed to delete document: $error");
          });
        } else {
          print("Invalid index");
        }
      }).catchError((error) {
        print("Failed to fetch documents: $error");
      });
    }
  }

  void reinsertData(Map<String, dynamic> data) {
    FirebaseFirestore.instance
        .collection(selectedCollection)
        .add(data)
        .then((value) {
      print("Data reinserted successfully");
    }).catchError((error) {
      print("Failed to reinsert data: $error");
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;

    return MyScaffold(
      onPressed: () {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Text('Select a Month'),
              content: SizedBox(
                width: double.maxFinite,
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: months.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(months[index]),
                      onTap: () {
                        Navigator.pop(context);
                        _onMonthSelected(months[index]);
                      },
                    );
                  },
                ),
              ),
            );
          },
        );
      },
      icon: Icons.calendar_today,
      body: Scaffold(
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: screenWidth > 370 ? 15 : 10),
          height:
              screenWidth > 370 ? screenHeight / 1.175 : screenHeight / 1.16,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 10, left: 10, right: 50),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30.0),
                      border: Border.all(color: Colors.black)),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10.0),
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: DropdownButton<String>(
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedValue = newValue!;
                        });
                        fetchData();
                      },
                      value: selectedValue,
                      items: list.map((item) {
                        return DropdownMenuItem<String>(
                          value: item,
                          child: Text(
                            item,
                            style: const TextStyle(
                                fontFamily: 'Poppins', fontSize: 16),
                          ),
                        );
                      }).toList(),
                      isExpanded: true,
                      underline: const SizedBox
                          .shrink(), // Removes the default underline
                      hint: const Text(
                        'Select',
                        style: TextStyle(color: Colors.grey),
                      ),
                      style: const TextStyle(
                          color: Colors.black), // Dropdown text color
                    ),
                  ),
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    fetchData();
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: BoxShadowWidget(
                      boxShadowChild: !showReadings
                          ? const Center(
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  SizedBox(
                                    width: 100,
                                    height: 100,
                                    child: CircularProgressIndicator(
                                      color: Colors.deepPurple,
                                      strokeWidth: 3.0,
                                    ),
                                  ),
                                  Text("Loading"),
                                ],
                              ),
                            )
                          : bpReadings.isEmpty
                              ? const Center(
                                  child: Text("No Readings Available"))
                              : ListView.builder(
                                  itemCount: bpReadings.length,
                                  itemBuilder: (context, index) {
                                    return ListTile(
                                      leading: CircleAvatar(
                                        child: Text('${index + 1}'),
                                      ),
                                      title: Text(
                                          'Systolic: ${bpReadings[index]['systolic'] ?? "Unknown"} Diastolic: ${bpReadings[index]['diastolic'] ?? "Unknown"}',
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize:
                                                  screenWidth > 370 ? 15 : 13)),
                                      subtitle: Text(
                                        '${bpReadings[index]['day'] ?? "Unknown"} | ${bpReadings[index]['date'] ?? "Unknown"} | ${bpReadings[index]['time'] ?? "Unknown"}',
                                        style:
                                            const TextStyle(color: Colors.grey),
                                      ),
                                      trailing: IconButton(
                                        icon: const Icon(Icons.delete),
                                        onPressed: () {
                                          deleteEntries(context, index);
                                        },
                                      ),
                                    );
                                  },
                                ),
                    ),
                  ),
                ),
              ),
              BoxShadowWidget(
                boxShadowChild: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Average",
                            style: TextStyle(
                                color: Colors.deepPurple,
                                fontSize: 12,
                                fontWeight: FontWeight.bold)),
                        Text(
                          "Systolic: ${systolicAverage.toStringAsFixed(2)} Diastolic: ${diastolicAverage.toStringAsFixed(2)}",
                          style: const TextStyle(
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      onPressed: () {
                        deleteAllEntries(context);
                      },
                      child: const Column(
                        children: [
                          Icon(
                            Icons.delete_sweep_rounded,
                            color: Colors.deepPurple,
                            size: 25,
                          ),
                          Text(
                            'Delete All',
                            style: TextStyle(
                              fontSize: 8,
                              color: Colors.deepPurple,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              loading
                  ? LinearProgressIndicator(
                      borderRadius: const BorderRadius.all(Radius.circular(10)),
                      minHeight: 12,
                      value: value,
                    )
                  : Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6.0),
                      child: ElevatedButton(
                          child: const Text("Export to Excel"),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white),
                          onPressed: () {
                            _startTimer();
                          }),
                    ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const SetBloodPressure()));
          },
          child: const Icon(Icons.add),
        ),
      ),
      title: 'BP Readings',
    );
  }
}
