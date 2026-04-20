import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentAccount {
  const StudentAccount({
    required this.uid,
    required this.studentId,
    required this.email,
    required this.department,
  });

  final String uid;
  final String studentId;
  final String email;
  final String department;

  factory StudentAccount.fromMap(Map<String, dynamic> data) {
    return StudentAccount(
      uid: data['uid'] as String? ?? '',
      studentId: data['studentId'] as String? ?? '',
      email: data['email'] as String? ?? '',
      department: data['department'] as String? ?? '',
    );
  }
}

class AuthService {
  AuthService._();

  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<void> registerStudent({
    required String studentId,
    required String email,
    required String department,
    required String password,
  }) async {
    final UserCredential credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final User? user = credential.user;
    if (user == null) {
      throw FirebaseAuthException(
        code: 'registration-failed',
        message: 'User account could not be created.',
      );
    }

    await _firestore.collection('students').doc(user.uid).set({
      'uid': user.uid,
      'studentId': studentId,
      'email': email,
      'department': department,
      'createdAt': FieldValue.serverTimestamp(),
    });

    await _auth.signOut();
  }

  static Future<void> login({
    required String email,
    required String password,
  }) {
    return _auth.signInWithEmailAndPassword(email: email, password: password);
  }

  static Future<void> logout() {
    return _auth.signOut();
  }

  static Future<StudentAccount?> getCurrentStudentAccount() async {
    final User? user = _auth.currentUser;
    if (user == null) {
      return null;
    }

    final DocumentSnapshot<Map<String, dynamic>> snapshot =
        await _firestore.collection('students').doc(user.uid).get();

    if (!snapshot.exists || snapshot.data() == null) {
      return StudentAccount(
        uid: user.uid,
        studentId: '',
        email: user.email ?? '',
        department: '',
      );
    }

    return StudentAccount.fromMap(snapshot.data()!);
  }
}
