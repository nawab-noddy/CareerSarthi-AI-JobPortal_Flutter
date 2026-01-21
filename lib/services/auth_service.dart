import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Get current user (helper)
  User? get currentUser => _auth.currentUser;

  // 1. Sign Up Logic (Create Account + Save Role)
  Future<String?> signUp({
    required String email,
    required String password,
    required String name,
    required String role, // 'Employer' or 'Seeker'
  }) async {
    try {
      // A. Create User in Firebase Auth
      UserCredential result = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password
      );

      // B. Save User Details (Name & Role) in Firestore Database
      await _firestore.collection('users').doc(result.user!.uid).set({
        'uid': result.user!.uid,
        'email': email,
        'name': name,
        'role': role,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return null; // Success (No error message)
    } on FirebaseAuthException catch (e) {
      return e.message; // Return the error (e.g., "Weak Password")
    }
  }

  // 2. Login Logic
  Future<String?> signIn({required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null; // Success
    } on FirebaseAuthException catch (e) {
      return e.message;
    }
  }

  // 3. Get Role (To decide which dashboard to show)
  Future<String> getUserRole() async {
    final user = _auth.currentUser;
    if (user != null) {
      final doc = await _firestore.collection('users').doc(user.uid).get();
      if (doc.exists) {
        return doc.data()?['role'] ?? 'Seeker';
      }
    }
    return 'Seeker'; // Default
  }

  // 4. Logout
  Future<void> signOut() async {
    await _auth.signOut();
  }
}