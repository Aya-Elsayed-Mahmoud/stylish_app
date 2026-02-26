import 'package:flutter/material.dart';

class InvisibleButton extends StatelessWidget {
  final VoidCallback onTap;
  final String text;
  final Color color;

  const InvisibleButton({
    super.key,
    required this.onTap,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(color: color),
      ),
    );
  }
}
