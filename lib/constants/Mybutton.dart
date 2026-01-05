import 'package:flutter/material.dart';
class Mybutton extends StatelessWidget {
  final String text;
  final VoidCallback f;
  final Color color;
  final Color forcolor;
  final double dim;
  const Mybutton({
    super.key,
    required this.text,
    required this.f,
    required this.color,
    required this.forcolor,
    this.dim = 60.0,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: f,
      child: Text(
        text,
        style: TextStyle(fontSize: 18),
      ),
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all(color),
        foregroundColor: MaterialStateProperty.all(forcolor),
        padding: MaterialStateProperty.all(
            EdgeInsets.symmetric(horizontal: dim, vertical: 8)),
        shape: MaterialStateProperty.all(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(6))),
      ),
    );
  }
}