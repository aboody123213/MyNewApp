import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../customer/customer_home_screen.dart';
import '../vendor/vendor_home_screen.dart';

class CheckUserTypeScreen extends StatelessWidget {
  const CheckUserTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: checkUserType(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        } else if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text("خطأ: ${snapshot.error}")),
          );
        } else {
          final String role = snapshot.data as String;
          if (role == "vendor") {
            return const VendorHomeScreen();
          } else {
            return const CustomerHomeScreen();
          }
        }
      },
    );
  }

  Future<String> checkUserType() async {
    final uid = FirebaseAuth.instance.currentUser!.uid;
    final doc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();

    if (doc.exists && doc.data() != null) {
      return doc.data()!['role'] ?? 'customer';
    } else {
      return 'customer';
    }
  }
}
