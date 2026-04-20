class Facility {
  const Facility({
    required this.title,
    required this.imagePath,
    required this.description,
  });

  final String title;
  final String imagePath;
  final String description;
}

class StudentProfile {
  const StudentProfile({
    required this.name,
    required this.department,
    required this.imagePath,
  });

  final String name;
  final String department;
  final String imagePath;
}
