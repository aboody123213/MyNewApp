import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductScreen extends StatelessWidget {
  final String category;
  const ProductScreen({required this.category});

  @override
  Widget build(BuildContext context) {
    final productsRef = FirebaseFirestore.instance
        .collection('products')
        .where('category', isEqualTo: category);

    return Scaffold(
      appBar: AppBar(title: Text("منتجات $category")),
      body: StreamBuilder<QuerySnapshot>(
        stream: productsRef.snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting)
            return Center(child: CircularProgressIndicator());

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) return Center(child: Text("لا توجد منتجات"));

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final data = docs[index].data() as Map<String, dynamic>;
              return Card(
                margin: EdgeInsets.all(8),
                child: ListTile(
                  leading: Image.network(data['imageUrl'],
                      width: 50, height: 50, fit: BoxFit.cover),
                  title: Text(data['name']),
                  subtitle: Text("السعر: ${data['price']} د.ع"),
                  trailing: ElevatedButton(
                    onPressed: () {
                      // تنفيذ الطلب لاحقًا
                    },
                    child: Text("طلب الآن"),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
