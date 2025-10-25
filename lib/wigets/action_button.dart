import 'package:flutter/material.dart';


class ActionButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color buttonColor;
  final Color textColor;
  final String text;

  const ActionButton({super.key,
    required this.onTap,
    required this.text,
    required this.buttonColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(16)
        ),
        child: Text(text,
          style: TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 16,
              color: textColor
          ),
        ),
      ),
    );
  }
}
