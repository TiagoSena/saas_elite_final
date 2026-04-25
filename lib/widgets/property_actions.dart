import 'package:flutter/material.dart';
import 'package:saas_elite_final/models/property.dart';
import 'package:saas_elite_final/views/edit_property_view.dart';
import 'package:saas_elite_final/views/delete_property_view.dart';

class PropertyActions extends StatelessWidget {
  final Property property;

  PropertyActions({required this.property});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        IconButton(
          icon: Icon(Icons.edit),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => EditPropertyView(property: property)),
            );
          },
        ),
        IconButton(
          icon: Icon(Icons.delete),
          onPressed: () {
            showDialog(
              context: context,
              builder: (context) => DeletePropertyView(property: property),
            );
          },
        ),
      ],
    );
  }
}
