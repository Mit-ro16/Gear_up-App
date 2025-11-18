
// import 'package:flutter/material.dart';
// import 'package:garage_spare_parts_application/core/constants/string_constants.dart';

// class AddMerchandiseButton extends StatelessWidget {
//   const AddMerchandiseButton({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: ElevatedButton.icon(
//         onPressed: () => _onAddMerchandisePressed(context),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: const Color.fromARGB(255, 3, 53, 97),
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         icon: const Icon(Icons.add, color: Colors.white),
//         label: const Text(
//           StringConstants.addMerchandiseButton,
//           style: TextStyle(color: Colors.white, fontSize: 15),
//         ),
//       ),
//     );
//   }

//   void _onAddMerchandisePressed(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text(StringConstants.addMerchandiseTitle),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: const [
//             TextField(
//               decoration: InputDecoration(
//                 labelText: StringConstants.itemNameLabel,
//                 border: OutlineInputBorder(),
//               ),
//             ),
//             SizedBox(height: 12),
//             TextField(
//               decoration: InputDecoration(
//                 labelText: StringConstants.pointsRequiredLabel,
//                 border: OutlineInputBorder(),
//               ),
//               keyboardType: TextInputType.number,
//             ),
//           ],
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text(StringConstants.cancel),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: const Color.fromARGB(255, 3, 53, 97),
//             ),
//             onPressed: () {
//               Navigator.pop(context);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 const SnackBar(content: Text(StringConstants.successMessage)),
//               );
//             },
//             child: const Text(StringConstants.add,
//                 style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }
// }
