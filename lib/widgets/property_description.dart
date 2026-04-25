import 'package:flutter/material.dart';

class PropertyDescription extends StatelessWidget {
  final String description;

  PropertyDescription({required this.description});

  @override
  Widget build(BuildContext context) {
    return Text(
      description,
      style: TextStyle(fontSize: 16),
    );
  }
}
