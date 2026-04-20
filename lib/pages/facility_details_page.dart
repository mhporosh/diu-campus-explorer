import 'package:flutter/material.dart';

import '../services/app_drawer.dart';
import '../services/app_routes.dart';
import '../services/models.dart';

class FacilityDetailsPage extends StatelessWidget {
  const FacilityDetailsPage({super.key, required this.facility});

  final Facility facility;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(facility.title)),
      drawer: const AppDrawer(currentRoute: AppRoutes.home),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(facility.imagePath, fit: BoxFit.cover),
            ),
            const SizedBox(height: 16),
            Text(
              facility.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              facility.description,
              style: const TextStyle(fontSize: 16, height: 1.4),
            ),
          ],
        ),
      ),
    );
  }
}
