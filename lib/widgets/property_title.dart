import 'package:flutter/material.dart';

class PropertyTitle extends StatelessWidget {
  final String title;

  PropertyTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
    );
  }
}
