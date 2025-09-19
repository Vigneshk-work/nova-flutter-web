import 'package:flutter/material.dart';

class SpeechBubble extends StatelessWidget {
  final String predictionValue;
  final String withOutTreatmentValue;
  final String metric;
  final Color predictionValueColor;
  const SpeechBubble(
      {super.key,
      required this.predictionValue,
      required this.withOutTreatmentValue,
      required this.metric,
      required this.predictionValueColor});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: BubbleClipper(),
      child: Container(
        padding: EdgeInsets.fromLTRB(20, 15, 20, 40),
        // padding: EdgeInsets.fromLTRB(left, top, right, bottom),
        color: const Color(0xFFF5F5FA), // light grey background
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              children: [
                const Text(
                  'Without treatment:',
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.amber,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  withOutTreatmentValue,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber[600],
                  ),
                ),
                Text(
                  metric,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.amber[600],
                  ),
                ),
              ],
            ),
            // Prediction value
            Column(
              children: [
                Text(
                  'With treatment:',
                  style: TextStyle(
                    fontSize: 13,
                    color: predictionValueColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  predictionValue,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: predictionValueColor,
                  ),
                ),
                Text(
                  metric,
                  style: TextStyle(
                    fontSize: 12,
                    color: predictionValueColor,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class BubbleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double radius = 15.0;
    const double triangleHeight = 15;
    const double triangleWidth = 25;

    // Calculate the center position for the triangle
    final triangleCenter = size.width - triangleWidth;

    final path = Path();

    // Top left corner
    path.moveTo(radius, 0);

    // Top edge
    path.lineTo(size.width - radius, 0);
    path.quadraticBezierTo(size.width, 0, size.width, radius);

    // Right edge
    path.lineTo(size.width, size.height - radius - triangleHeight);
    path.quadraticBezierTo(size.width, size.height - triangleHeight,
        size.width - radius, size.height - triangleHeight);

    // Bottom edge with triangle in bottom-right corner (pointing straight down)
    path.lineTo(
        triangleCenter + triangleWidth / 2, size.height - triangleHeight);
    path.lineTo(triangleCenter, size.height); // Triangle tip (straight down)
    path.lineTo(
        triangleCenter - triangleWidth / 2, size.height - triangleHeight);

    // Left side
    path.lineTo(radius, size.height - triangleHeight);
    path.quadraticBezierTo(0, size.height - triangleHeight, 0,
        size.height - radius - triangleHeight);

    // Left edge
    path.lineTo(0, radius);
    path.quadraticBezierTo(0, 0, radius, 0);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
