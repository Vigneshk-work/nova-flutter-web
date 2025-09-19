import 'package:flutter/material.dart';

class NavButton extends StatelessWidget {
  final IconData icon;
  final bool isActive;
  final void Function() onTap;
  const NavButton({super.key, required this.icon, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(
          color: Colors.indigo,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Icon(
          icon,
          color: isActive ? Colors.indigo[900] : Colors.grey[500],
          size: 20,
        ),
      ),
    );
  }
}
