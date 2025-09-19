// import 'package:flutter/material.dart';
//
// class AllPredictionsChartHeader extends StatelessWidget {
//   final String type;
//   final String level;
//   final String metric;
//   final Color color;
//
//   const AllPredictionsChartHeader({
//     super.key,
//     required this.type,
//     required this.level,
//     required this.metric,
//     required this.color,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     // Get screen width to make responsive adjustments
//     final screenWidth = MediaQuery.of(context).size.width;
//
//     // Adjust font sizes based on screen width
//     final titleSize = screenWidth < 360 ? 14.0 : 16.0;
//     final levelSize = screenWidth < 360 ? 16.0 : 18.0;
//
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(22), // Keeping the more rounded corners
//         color: Colors.white,
//         boxShadow: const [
//           BoxShadow(
//             color: Colors.black12,
//             blurRadius: 6,
//             offset: Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Row(
//         children: [
//           // Chart type and icon
//           Expanded(
//             child: Row(
//               children: [
//                 Icon(
//                   type == 'Blood Sugar' ? Icons.bloodtype_outlined : Icons.monitor_weight_outlined,
//                   color: color,
//                   size: 22,
//                 ),
//                 const SizedBox(width: 8),
//                 Flexible(
//                   child: Text(
//                     type,
//                     style: TextStyle(
//                       fontSize: titleSize,
//                       fontWeight: FontWeight.w500,
//                       color: color,
//                     ),
//                     overflow: TextOverflow.ellipsis,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           // Level indicator
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Text(
//                 level,
//                 style: TextStyle(
//                   color: color,
//                   fontSize: levelSize,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               const SizedBox(width: 2),
//               Text(
//                 metric,
//                 style: TextStyle(
//                   color: color,
//                   fontSize: 14,
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(width: 8),
//
//           // Chart icon with circular background
//           // GestureDetector(
//           //   onTap: () {},
//           //   child: Container(
//           //     padding: const EdgeInsets.all(6),
//           //     decoration: const BoxDecoration(
//           //       shape: BoxShape.circle,
//           //       color: Colors.white,
//           //       boxShadow: [
//           //         BoxShadow(
//           //           color: Colors.black12,
//           //           blurRadius: 6,
//           //           offset: Offset(0, 3),
//           //         ),
//           //       ],
//           //     ),
//           //     child: Icon(Icons.bar_chart_outlined, color: color, size: 20),
//           //   ),
//           // ),
//
//           // const SizedBox(width: 8),
//
//           // Info icon with circular background
//           GestureDetector(
//             onTap: () {},
//             child: Container(
//               padding: const EdgeInsets.all(6),
//               decoration: const BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.white,
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black12,
//                     blurRadius: 6,
//                     offset: Offset(0, 3),
//                   ),
//                 ],
//               ),
//               child: Icon(Icons.info_outline, color: color, size: 18),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class AllPredictionsChartHeader extends StatelessWidget {
  final String type;
  final String level;
  final String metric;
  final Color color;

  const AllPredictionsChartHeader({
    super.key,
    required this.type,
    required this.level,
    required this.metric,
    required this.color,
  });

  void _showInfoDialog(BuildContext context) {
    print("this is type $type");
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: color,
                size: 24,
              ),
              const SizedBox(width: 8),
              const Text(
                'Chart Information',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Apis',
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 20,
                    height: 3,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Yellow line represents progress without treatment',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontFamily: 'Apis',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 20,
                    height: 3,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${type == 'Blood Sugar' ? 'Red' : 'Blue'} line represents progress when on Rybelsus treatment',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.black,
                        fontFamily: 'Apis',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text(
                'Got it',
                style: TextStyle(
                  color: Color.fromRGBO(171, 44, 44, 1),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Get screen width to make responsive adjustments
    final screenWidth = MediaQuery.of(context).size.width;

    // Adjust font sizes based on screen width
    final titleSize = screenWidth < 360 ? 14.0 : 16.0;
    final levelSize = screenWidth < 360 ? 16.0 : 18.0;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        // Keeping the more rounded corners
        color: Colors.white,
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // Chart type and icon
          Expanded(
            child: Row(
              children: [
                Icon(
                  type == 'Blood Sugar'
                      ? Icons.bloodtype_outlined
                      : Icons.monitor_weight_outlined,
                  color: color,
                  size: 22,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    type,
                    style: TextStyle(
                      fontSize: titleSize,
                      fontWeight: FontWeight.w500,
                      color: color,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),

          // Level indicator
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                level,
                style: TextStyle(
                  color: color,
                  fontSize: levelSize,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(width: 2),
              Text(
                metric,
                style: TextStyle(
                  color: color,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),

          const SizedBox(width: 8),

          // Info icon with circular background
          GestureDetector(
            onTap: () => _showInfoDialog(context),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Icon(Icons.info_outline, color: color, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}
