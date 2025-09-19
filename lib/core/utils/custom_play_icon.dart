import 'package:flutter/material.dart';

class CustomPlayIcon extends StatelessWidget {
  final double? size;
  const CustomPlayIcon({
    super.key,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).primaryColor.withOpacity(0.5),
          border: Border.all(
            color: Colors.white,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.white.withOpacity(0.7),
              blurRadius: 10,
              spreadRadius: 7,
            ),
          ],
        ),
        padding: const EdgeInsets.all(5),
        child: Icon(
          Icons.play_arrow_rounded,
          color: Colors.white,
          size: size ?? 16,
        ),
      ),
    );
  }
}
