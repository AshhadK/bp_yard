import 'package:demo_project/widget/constants.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../widget/box_shadow_widget.dart';
import '../widget/bp_picker.dart';
import '../widget/footer.dart';
import '../widget/my_scaffold_widget.dart';
import 'readings_list.dart';

class SetBloodPressure extends StatefulWidget {
  const SetBloodPressure({super.key});

  @override
  State<SetBloodPressure> createState() => _SetBloodPressureState();
}

class _SetBloodPressureState extends State<SetBloodPressure> {
  DateTime currentDateTime = DateTime.now();
  int sysValue = 120;
  int diaValue = 80;
  List<String> list = <String>['Dadda', 'Ammi'];
  String selectedValue = 'Dadda';

  void showSnackBar(BuildContext context) {
    const snackBar = SnackBar(
      duration: Duration(milliseconds: 350),
      content: Text(
        'Reading Added',
        style: TextStyle(color: purple, fontWeight: FontWeight.bold),
      ),
      backgroundColor: Colors.white,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void addReadings(sys, dia, date, day, time, month, selectedValue) {
    String collection = selectedValue == 'Dadda'
        ? 'readings$month'
        : 'readings$selectedValue$month';
    db.collection(collection).add({
      'date': date,
      'day': day,
      'time': time,
      'diastolic': dia,
      'systolic': sys
    });
    showSnackBar(context);
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    // String formattedDate = DateFormat('dd-MMMM-yyyy').format(currentDateTime);
    String month = DateFormat('MMMM').format(currentDateTime);
    String date = DateFormat('dd MMMM').format(currentDateTime);
    String time = DateFormat('hh:mm a').format(currentDateTime);
    String day = DateFormat("EEE").format(currentDateTime);

    return MyScaffold(
      title: 'Set Blood Pressure',
      body: Stack(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 26),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 25),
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
                Container(
                  margin: (screenWidth > 370)
                      ? const EdgeInsets.symmetric(vertical: 10)
                      : const EdgeInsets.symmetric(vertical: 0),
                  child: BoxShadowWidget(
                      boxShadowChild: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              const Text(
                                "Systolic",
                                style: TextStyle(
                                    fontSize: 23, fontWeight: FontWeight.w800),
                              ),
                              BloodPressurePicker(
                                initialValue: 120,
                                maxValue: 160,
                                minValue: 10,
                                onChanged: (value) {
                                  setState(() {
                                    sysValue = value;
                                  });
                                },
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              const Text(
                                "Diastolic",
                                style: TextStyle(
                                    fontSize: 23, fontWeight: FontWeight.w800),
                              ),
                              BloodPressurePicker(
                                initialValue: 80,
                                maxValue: 160,
                                minValue: 10,
                                onChanged: (value) {
                                  setState(() {
                                    diaValue = value;
                                  });
                                },
                              ),
                            ],
                          )
                        ],
                      ),
                    ],
                  )),
                ),
                ElevatedButton(
                    onPressed: () {
                      addReadings(sysValue, diaValue, date, day, time, month,
                          selectedValue);
                    },
                    child: const Text("Add Readings")),
              ],
            ),
          ),
          const Positioned(
            bottom: 0,
            child: Footer(
              title: "Show Readings",
              page: ReadingsList(),
            ),
          ),
        ],
      ),
    );
  }
}
