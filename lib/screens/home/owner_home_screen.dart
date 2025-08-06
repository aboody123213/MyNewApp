import 'package:flutter/material.dart';
import 'add_product_screen.dart';

class OwnerHomeScreen extends StatelessWidget {
  const OwnerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("منتجاتي"),
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => AddProductScreen()),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Text("هنا يتم عرض المنتجات المضافة من قاعدة البيانات",
            style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
