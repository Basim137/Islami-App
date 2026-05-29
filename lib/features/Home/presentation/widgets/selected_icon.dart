import 'package:flutter/material.dart';

class SelectedIconWAnimation extends StatelessWidget {
  final Function()? onPressed;
  final IconData icon;
  final bool isSelected;
  const SelectedIconWAnimation({
    super.key,
    required this.isSelected,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: AnimatedContainer(
        decoration: BoxDecoration(
          color: isSelected ? const Color.fromARGB(150, 33, 33, 33) : null,
          borderRadius: BorderRadius.circular(20),
        ),
        margin: isSelected ? EdgeInsets.only(bottom: 14) : EdgeInsets.zero,
        padding: isSelected
            ? EdgeInsets.symmetric(horizontal: 18, vertical: 3)
            : EdgeInsets.zero,
        duration: Duration(milliseconds: 200),
        child: isSelected
            ? Icon(icon, color: Colors.white, size: 28)
            : Icon(icon, size: 28),
      ),
    );
  }
}
