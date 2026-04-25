import 'package:flutter/material.dart';
import 'package:saas_elite_final/models/property.dart';
import 'package:saas_elite_final/views/property_detail_view.dart';

class PropertyListItem extends StatelessWidget {
  final Property property;

  PropertyListItem({required this.property});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(property.imageUrl, width: 50, height: 50, fit: BoxFit.cover),
      title: Text(property.title),
      subtitle: Text('\$${property.price.toStringAsFixed(2)}'),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PropertyDetailView(property: property)),
        );
      },
    );
  }
}
