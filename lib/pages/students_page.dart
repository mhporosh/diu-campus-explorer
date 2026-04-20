import 'package:flutter/material.dart';

import '../services/app_data_service.dart';
import '../services/models.dart';

class StudentsPage extends StatelessWidget {
  const StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<StudentProfile> students = AppDataService.students;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: students.length,
      separatorBuilder: (BuildContext context, int index) =>
          const SizedBox(height: 10),
      itemBuilder: (BuildContext context, int index) {
        final StudentProfile student = students[index];
        return Card(
          child: ListTile(
            leading: const CircleAvatar(
              child: Icon(Icons.person),
            ),
            title: Text(student.name),
            subtitle: Text(student.department),
          ),
        );
      },
    );
  }
}
