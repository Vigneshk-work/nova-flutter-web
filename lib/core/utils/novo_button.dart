import 'package:flutter/material.dart';
import 'package:novo_website/core/themes/app_font_size.dart';

class NovoButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isFullWidth;
  const NovoButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isFullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    return isFullWidth
        ? SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                backgroundColor: const Color.fromRGBO(0, 25, 100, 1),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: AppFontSize.s16),
              ),
              onPressed: onPressed,
              child: Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          )
        : ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromRGBO(0, 25, 100, 1),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                  vertical: AppFontSize.s10, horizontal: AppFontSize.s20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: onPressed,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          );
  }
}
