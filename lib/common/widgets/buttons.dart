import 'package:flutter/material.dart';

class BasicAppButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final Widget? content;
  final double? height;
  final double? width;
  final Color? color;

  const BasicAppButton({super.key,
    required this.onPressed,
    required this.title,
    this.content, this.height,
    this.width, this.color});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          minimumSize:Size(width??MediaQuery.of(context).size.width,
              height??50)),
        child:content??Text(title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w400,
          ),));
  }
}
