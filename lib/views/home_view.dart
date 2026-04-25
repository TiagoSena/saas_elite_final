import 'package:flutter/material.dart';
import 'package:saas_elite_final/services/firestore_service.dart';
import 'package:saas_elite_final/models/property.dart';
import 'package:saas_elite_final/views/property_detail_view.dart';
import 'package:saas_elite_final/views/add_property_view.dart';

class HomeView extends StatelessWidget {
  final FirestoreService _firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Properties'),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AddPropertyView()),
              );
            },
          ),
        ],
      ),
      body: FutureBuilder<List<Property>>(
        future: _firestoreService.getProperties(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No properties found.'));
          }
          return ListView.builder(
            itemCount: snapshot.data!.length,
            itemBuilder: (context, index) {
              final property = snapshot.data![index];
              return ListTile(
                title: Text(property.title),
                subtitle: Text('\$${property.price.toStringAsFixed(2)}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => PropertyDetailView(property: property)),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
