import 'package:flutter/material.dart';
import 'package:saas_elite_final/services/firestore_service.dart';
import 'package:saas_elite_final/models/property.dart';

class DeletePropertyView extends StatelessWidget {
  final Property property;
  final FirestoreService _firestoreService = FirestoreService();

  DeletePropertyView({required this.property});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Delete Property'),
      content: Text('Are you sure you want to delete ${property.title}?'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        TextButton(
          onPressed: () async {
            await _firestoreService.deleteProperty(property.id);
            Navigator.pop(context);
          },
          child: Text('Delete'),
        ),
      ],
    );
  }
}
