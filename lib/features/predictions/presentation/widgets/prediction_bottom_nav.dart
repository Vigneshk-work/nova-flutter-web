// import 'package:flutter/material.dart';
//
// import 'nav_button.dart';
// class PredictionBottomNav extends StatefulWidget {
//   const PredictionBottomNav({super.key});
//
//   @override
//   State<PredictionBottomNav> createState() => _PredictionBottomNavState();
// }
//
// class _PredictionBottomNavState extends State<PredictionBottomNav> {
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           NavButton(icon: Icons.arrow_back, isActive: _startMonth > 0, onTap: _scrollToPrevious),
//           NavButton(
//             icon: Icons.arrow_forward,
//             isActive: _startMonth < _actualData.length - _visibleMonths,
//             onTap: _scrollToNext,
//           ),
//         ],
//       ),
//     );
//   }
// }
