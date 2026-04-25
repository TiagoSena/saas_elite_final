import 'package:flutter/material.dart';
import 'package:saas_elite_final/models/property.dart';

class PropertyForm extends StatelessWidget {
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController priceController;
  final TextEditingController imageUrlController;
  final VoidCallback onSubmit;

  PropertyForm({
    required this.titleController,
    required this.descriptionController,
    required this.priceController,
    required this.imageUrlController,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: titleController,
          decoration: InputDecoration(labelText: 'Title'),
        ),
        TextField(
          controller: descriptionController,
          decoration: InputDecoration(labelText: 'Description'),
        ),
        TextField(
          controller: priceController,
          decoration: InputDecoration(labelText: 'Price'),
          keyboardType: TextInputType.number,
        ),
        TextField(
          controller: imageUrlController,
          decoration: InputDecoration(labelText: 'Image URL'),
        ),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: onSubmit,
          child: Text('Submit'),
        ),
      ],
    );
  }
}
