import 'package:flutter/material.dart';

class PropertyImage extends StatelessWidget {
  final String imageUrl;

  PropertyImage({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Image.network(
      imageUrl,
      width: double.infinity,
      height: 200,
      fit: BoxFit.cover,
    );
  }
}
