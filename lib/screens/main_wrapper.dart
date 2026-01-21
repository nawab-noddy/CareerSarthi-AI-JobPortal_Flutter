import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

// Placeholder imports (You will create these screens later)
// import 'employer_dashboard.dart';
// import 'seeker_dashboard.dart';
// import 'login_screen.dart';

class MainWrapper extends StatelessWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        // 1. Loading State
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        // 2. User Logged In? Check Role
        if (snapshot.hasData) {
          final uid = snapshot.data!.uid;

          return FutureBuilder<DocumentSnapshot>(
            future: FirebaseFirestore.instance.collection('users').doc(uid).get(),
            builder: (context, userSnapshot) {
              if (userSnapshot.connectionState == ConnectionState.waiting) {
                return const Scaffold(body: Center(child: CircularProgressIndicator()));
              }

              if (userSnapshot.hasData && userSnapshot.data != null) {
                final role = userSnapshot.data!['role'];

                // Redirect based on role
                if (role == 'Employer') {
                  return const Scaffold(body: Center(child: Text("Employer Dashboard")));
                } else {
                  return const Scaffold(body: Center(child: Text("Seeker Dashboard")));
                }
              }
              // Fallback
              return const Scaffold(body: Center(child: Text("Login Screen")));
            },
          );
        }

        // 3. User Logged Out? Show Login
        return const Scaffold(body: Center(child: Text("Login Screen")));
      },
    );
  }
}