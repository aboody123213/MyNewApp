import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class VendorProductsScreen extends StatelessWidget {
  const VendorProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      return const Scaffold(
        body: Center(child: Text("لم يتم تسجيل الدخول")),
      );
    }

    final productsRef = FirebaseFirestore.instance
        .collection('vendors')
        .doc(currentUser.uid)
        .collection('products')
        .orderBy('created_at', descending: true);

    return Scaffold(
      appBar: AppBar(title: const Text("منتجاتي")),
      body: StreamBuilder<QuerySnapshot>(
        stream: productsRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("لا توجد منتجات حالياً"));
          }

          final products = snapshot.data!.docs;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];
              final name = product['name'];
              final price = product['price'];

              return ListTile(
                leading: const Icon(Icons.fastfood),
                title: Text(name),
                subtitle: Text("السعر: \$${price.toString()}"),
              );
            },
          );
        },
      ),
    );
  }
}
