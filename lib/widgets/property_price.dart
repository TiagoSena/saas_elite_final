import 'package:flutter/material.dart';

class PropertyPrice extends StatelessWidget {
  final double price;

  PropertyPrice({required this.price});

  @override
  Widget build(BuildContext context) {
    return Text(
      '\$${price.toStringAsFixed(2)}',
      style: TextStyle(fontSize: 20, color: Colors.green),
    );
  }
}
