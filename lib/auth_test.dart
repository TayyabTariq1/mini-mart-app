  import 'package:firebase_auth/firebase_auth.dart';
  import 'package:cloud_firestore/cloud_firestore.dart';

  void testSignup() async {
    // 1️⃣ Firebase Authentication
    UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: "test@gmail.com",
      password: "123456",
    );

    // 2️⃣ Firestore me extra fields save karna
    await FirebaseFirestore.instance.collection('users').doc(userCredential.user!.uid).set({
      'name': 'Test User',
      'email': 'test@gmail.com',
      'phone': '1234567890',
      'age': 25,
    });
  }
