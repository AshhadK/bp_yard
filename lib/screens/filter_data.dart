import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:demo_project/widget/box_shadow_widget.dart';
import 'package:demo_project/widget/my_scaffold_widget.dart';
import 'set_bp.dart';

class FilterReadingsList extends StatefulWidget {
  const FilterReadingsList({super.key});

  @override
  State<FilterReadingsList> createState() => _FilterReadingsListState();
}

class _FilterReadingsListState extends State<FilterReadingsList> {
  List<Map<String, dynamic>> bpReadings = []; // List to store fetched city data
  List<Map<String, dynamic>> deletedEntries = [];
  String completeDateAndTime = "";
  double systolicAverage = 0.0;
  double diastolicAverage = 0.0;
  bool showReadings = false;
  @override
  void initState() {
    super.initState();
    fetchData();
    delay();
  }

  void delay() {
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {});
      showReadings = true;
      calculateAverages();
    });
  }

  void fetchData() async {
    try {
      QuerySnapshot<Map<String, dynamic>> querySnapshot =
          await FirebaseFirestore.instance
              .collection("readings")
              .orderBy("date", descending: true)
              // Order by dateTime in ascending order
              .get();

      List<Map<String, dynamic>> data =
          []; // Temporary list to hold fetched data

      for (var docSnapshot in querySnapshot.docs) {
        data.add(docSnapshot.data());
      }

      // Update state after collecting all data
      setState(() {
        bpReadings = List.from(data);
      });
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

    if (bpReadings.isNotEmpty) {
      systolicAverage = totalSystolic / bpReadings.length;
      diastolicAverage = totalDiastolic / bpReadings.length;
    }
  }

  void showSnackBarForAllDeletedValues(
    BuildContext context,
    List<Map<String, dynamic>> deletedDataList,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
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
      ),
    );
  }

  void showSnackBarForSingleDeletedValue(
      BuildContext context, int index, Map<String, dynamic> deletedData) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 700),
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
      ),
    );
  }

  void deleteAllEntries(BuildContext context) {
    List<Map<String, dynamic>> deletedDataList = [];

    FirebaseFirestore.instance
        .collection("readings")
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

  void deleteEntries(int index) {
    if (index >= 0 && index < bpReadings.length) {
      FirebaseFirestore.instance
          .collection("readings")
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
    FirebaseFirestore.instance.collection("readings").add(data).then((value) {
      print("Data reinserted successfully");
    }).catchError((error) {
      print("Failed to reinsert data: $error");
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return MyScaffold(
      body: Scaffold(
        body: Container(
          margin: EdgeInsets.symmetric(horizontal: 15),
          // decoration: BoxDecoration(
          //     border: Border.all(color: Colors.black, width: 2.0)),
          height: screenHeight / 1.22,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // ExportToExcelButton(),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    fetchData();
                  },
                  child: BoxShadowWidget(
                    boxShadowChild: !showReadings
                        ? const Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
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
                            ? const Center(child: Text("No Readings Available"))
                            : ListView.builder(
                                itemCount: bpReadings.length,
                                itemBuilder: (context, index) {
                                  return ListTile(
                                    leading: CircleAvatar(
                                      child: Text('${index + 1}'),
                                    ),
                                    title: Text(
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 15),
                                        'Systolic: ${bpReadings[index]['systolic'] ?? "Unknown"} Diastolic: ${bpReadings[index]['diastolic'] ?? "Unknown"}'),
                                    subtitle: Text(
                                      '${bpReadings[index]['day'] ?? "Unknown"} | ${bpReadings[index]['date'] ?? "Unknown"} | ${bpReadings[index]['time'] ?? "Unknown"}',
                                      style:
                                          const TextStyle(color: Colors.grey),
                                    ),
                                    trailing: IconButton(
                                      icon: const Icon(Icons.delete),
                                      onPressed: () {
                                        deleteEntries(index);
                                      },
                                    ),
                                  );
                                },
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
                          // IconButton(
                          //   icon: const Icon(Icons.delete),
                          //   color: purple,
                          //   iconSize: 30,
                          //   onPressed: () {
                          //     // Call deleteEntries with the index
                          //   },
                          // ),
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
