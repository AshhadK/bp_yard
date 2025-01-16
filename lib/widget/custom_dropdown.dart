// import 'package:flutter/material.dart';

// class DropDown extends StatefulWidget {
//   final List<String> list;
//   final String selectedValue;
//   final Function onChanged;
//   const DropDown({
//     super.key,
//     required this.list,
//     required this.onChanged,
//     required this.selectedValue,
//   });

//   @override
//   State<DropDown> createState() => _DropDownState();
// }

// class _DropDownState extends State<DropDown> {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(30.0),
//             border: Border.all(color: Colors.black)),
//         child: Container(
//           margin: const EdgeInsets.symmetric(horizontal: 10.0),
//           padding: const EdgeInsets.symmetric(horizontal: 10.0),
//           child: DropdownButton<String>(
//             value: widget.selectedValue.isEmpty ?widget.list[0]:  widget.selectedValue!,
//             onChanged: (String? newValue) {
//               widget.onChanged(newValue);
//             },
//             items: widget.list.map((item) {
//               return DropdownMenuItem<String>(
//                 value: item,
//                 child: Text(
//                   item,
//                   style: const TextStyle(fontFamily: 'Poppins', fontSize: 16),
//                 ),
//               );
//             }).toList(),
//             isExpanded: true,
//             underline: const SizedBox.shrink(), // Removes the default underline
//             hint: const Text(
//               'Select',
//               style: TextStyle(color: Colors.grey),
//             ),
//             style: const TextStyle(color: Colors.black), // Dropdown text color
//           ),
//         ),
//       ),
//     );
//   }
// }
