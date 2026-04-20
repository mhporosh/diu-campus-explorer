import 'models.dart';

class AppDataService {
  const AppDataService._();

  static const List<Facility> facilities = [
    Facility(
      title: 'Library',
      imagePath: 'assets/images/library.jpg',
      description:
          'The central library provides quiet study zones, digital journals, and group discussion corners for students.',
    ),
    Facility(
      title: 'Cafeteria',
      imagePath: 'assets/images/cafeteria.jpg',
      description:
          'Our cafeteria offers affordable meals, snacks, and a comfortable social space for students throughout the day.',
    ),
    Facility(
      title: 'Playground',
      imagePath: 'assets/images/playground.jpg',
      description:
          'The playground hosts outdoor games, fitness activities, and student events in an open green environment.',
    ),
    Facility(
      title: 'Classrooms',
      imagePath: 'assets/images/classrooms.jpg',
      description:
          'Smart classrooms are equipped with projectors, modern seating, and collaborative learning tools.',
    ),
    Facility(
      title: 'Labs',
      imagePath: 'assets/images/labs.jpg',
      description:
          'Computer and engineering labs provide hands-on sessions, practical assignments, and research support.',
    ),
    Facility(
      title: 'Auditorium',
      imagePath: 'assets/images/auditorium.jpg',
      description:
          'The auditorium is used for seminars, workshops, cultural programs, and major university gatherings.',
    ),
  ];

  static const List<StudentProfile> students = [
    StudentProfile(
      name: 'Ayesha Rahman',
      department: 'Computer Science and Engineering',
      imagePath: 'assets/images/library.jpg',
    ),
    StudentProfile(
      name: 'Mahin Islam',
      department: 'Software Engineering',
      imagePath: 'assets/images/cafeteria.jpg',
    ),
    StudentProfile(
      name: 'Nabila Sultana',
      department: 'Electrical and Electronic Engineering',
      imagePath: 'assets/images/playground.jpg',
    ),
    StudentProfile(
      name: 'Siam Ahmed',
      department: 'Civil Engineering',
      imagePath: 'assets/images/classrooms.jpg',
    ),
    StudentProfile(
      name: 'Tahmid Hasan',
      department: 'Mechanical Engineering',
      imagePath: 'assets/images/labs.jpg',
    ),
    StudentProfile(
      name: 'Farzana Karim',
      department: 'Architecture',
      imagePath: 'assets/images/auditorium.jpg',
    ),
    StudentProfile(
      name: 'Nafisa Chowdhury',
      department: 'Business Administration',
      imagePath: 'assets/images/library.jpg',
    ),
    StudentProfile(
      name: 'Rafid Hossain',
      department: 'Economics',
      imagePath: 'assets/images/cafeteria.jpg',
    ),
    StudentProfile(
      name: 'Tasnim Jahan',
      department: 'English',
      imagePath: 'assets/images/playground.jpg',
    ),
    StudentProfile(
      name: 'Shafiul Alam',
      department: 'Mathematics',
      imagePath: 'assets/images/classrooms.jpg',
    ),
  ];
}
