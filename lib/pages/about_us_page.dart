import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class AboutUsPage extends StatefulWidget {
  const AboutUsPage({super.key});

  @override
  State<AboutUsPage> createState() => _AboutUsPageState();
}

class _AboutUsPageState extends State<AboutUsPage> {
  late Future<StudentAccount?> _studentFuture;

  @override
  void initState() {
    super.initState();
    _studentFuture = AuthService.getCurrentStudentAccount();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<StudentAccount?>(
      future: _studentFuture,
      builder: (BuildContext context, AsyncSnapshot<StudentAccount?> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return const Center(
            child: Text('Failed to load student data from Firestore.'),
          );
        }

        final StudentAccount? student = snapshot.data;
        if (student == null) {
          return const Center(
            child: Text('No logged in student found.'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 18),
              Stack(
                alignment: Alignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.asset(
                      'assets/images/profile.jpg',
                      width: 250,
                      height: 250,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    width: 90,
                    height: 90,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.school,
                      size: 48,
                      color: Colors.indigo,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Student ID: ${student.studentId.isEmpty ? 'N/A' : student.studentId}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Student Email: ${student.email.isEmpty ? 'N/A' : student.email}',
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),
              Text(
                'Department: ${student.department.isEmpty ? 'N/A' : student.department}',
                style: const TextStyle(fontSize: 16),
              ),
            ],
          ),
        );
      },
    );
  }
}
