import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'pages/order_confirmed_page.dart';
import 'firebase_options.dart';
import 'login_page.dart';
import 'pages/main_page.dart';
import 'pages/orders_page.dart';
import 'pages/messages_page.dart';
import 'pages/checkout_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MiniMartApp());
}

class MiniMartApp extends StatelessWidget {
  const MiniMartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MiniMart',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const AuthGate(),
      routes: {
    '/orders': (_) => const OrdersPage(),
    '/messages': (_) => const MessagesPage(),
    '/checkout': (_) => const CheckoutPage(),   
    '/orderConfirmed': (context) => const OrderConfirmedPage(),
    '/main': (context) => const MainPage(),
  },
    );
  }
}

/// 🔐 AUTH GATE
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (snapshot.hasData) {
          return const MainPage(); // ✅ Logged in
        } else {
          return const LoginPage(); // ❌ Not logged in
        }
      },
    );
  }
}