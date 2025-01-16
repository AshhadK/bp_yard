import 'package:flutter/material.dart';

class BloodPressurePicker extends StatefulWidget {
  final int minValue;
  final int maxValue;
  final int initialValue;
  final ValueChanged<int> onChanged;

  BloodPressurePicker({
    required this.minValue,
    required this.maxValue,
    required this.initialValue,
    required this.onChanged,
  });

  @override
  _BloodPressurePickerState createState() => _BloodPressurePickerState();
}

class _BloodPressurePickerState extends State<BloodPressurePicker> {
  int _selectedValue = 0;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;
    double screenWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      height: screenWidth > 370 ? screenHeight / 2.247 : screenHeight / 2.29,
      width: screenWidth > 370 ? 70 : 60,
      child: ListWheelScrollView(
        itemExtent: 50,
        onSelectedItemChanged: (index) {
          setState(() {
            _selectedValue = widget.minValue + (index * 5);
          });
          widget.onChanged(
              _selectedValue); // Notify parent widget of the selected value.
        },
        physics: const FixedExtentScrollPhysics(),
        controller: FixedExtentScrollController(
          initialItem: (widget.initialValue - widget.minValue) ~/ 5,
        ),
        children: List.generate(
          (widget.maxValue - widget.minValue) ~/ 5 + 1,
          (index) {
            final itemValue = widget.minValue + (index * 5);
            final isSelected = itemValue == _selectedValue;
            return Container(
              decoration: BoxDecoration(
                  color: isSelected
                      ? const Color.fromARGB(255, 255, 64, 128)
                      : const Color.fromARGB(90, 255, 64, 128),
                  border: isSelected
                      ? const Border.symmetric(
                          horizontal:
                              BorderSide(color: Colors.black, width: 2.0),
                        )
                      : const Border.symmetric(horizontal: BorderSide.none)),
              child: Center(
                child: Text(
                  itemValue.toString(),
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight:
                        isSelected ? FontWeight.w900 : FontWeight.normal,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
