import 'package:flutter/material.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    this.fontSize,
    this.fontWeight,
    required this.text,
    this.color,
    required this.isDone,
  });

  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final bool isDone;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        decoration: isDone ? TextDecoration.lineThrough : TextDecoration.none,
      ),
    );
  }
}
