// import 'package:flutter/material.dart';

// class PredictionAppBar extends StatelessWidget {
//   const PredictionAppBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Padding(
//       padding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Spacer(),
//           Icon(Icons.home_outlined, color: Colors.indigo, size: 26),
//           SizedBox(width: 26),
//           Icon(Icons.person_outline, color: Colors.indigo, size: 26),
//           SizedBox(width: 26),
//           Icon(Icons.settings_outlined, color: Colors.indigo, size: 26),
//         ],
//       ),
//     );
//   }

import 'package:flutter/material.dart';
import 'package:novo_website/features/predictions/presentation/screens/all_prediction_screen.dart';

class PredictionAppBar extends StatelessWidget implements PreferredSizeWidget {
  const PredictionAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 1,
      automaticallyImplyLeading: false, // Remove back button
      centerTitle: true,
      title: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // IconButton(
          //   icon:
          //       const Icon(Icons.home_outlined, color: Colors.indigo, size: 26),
          //   onPressed: () {
          //     Navigator.push(
          //       context,
          //       MaterialPageRoute(
          //         builder: (context) =>
          //             PredictionDetailsScreen(patientId: patientId),
          //       ),
          //     );
          //   },
          // ),
          // IconButton(
          //   icon: const Icon(Icons.person_outline,
          //       color: Colors.indigo, size: 26),
          //   onPressed: () {
          //     // Handle profile navigation
          //   },
          // ),
          IconButton(
            icon: const Icon(Icons.refresh,
                color:Color(0xFF0F2B7A), size: 26),
            onPressed: () {
              // Navigator.push(
              //   context,
              //   MaterialPageRoute(
              //     builder: (context) => PredictionDetailsScreen(),
              //   ),
              // );
              // Handle settings navigation
            },
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
