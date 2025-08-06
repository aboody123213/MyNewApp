import 'package:flutter/material.dart';
import 'product_screen.dart';

class CustomerHomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> categories = [
    {"name": "الأكل", "icon": Icons.fastfood},
    {"name": "الأراكيل", "icon": Icons.smoking_rooms},
    {"name": "توصيل طلبية", "icon": Icons.delivery_dining},
    {"name": "الكوزمتك", "icon": Icons.brush},
    {"name": "التسوق المنزلي", "icon": Icons.local_grocery_store},
    {"name": "الملابس", "icon": Icons.checkroom},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الأقسام")),
      body: GridView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: categories.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 3 / 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          final cat = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProductScreen(category: cat['name']),
                  ));
            },
            child: Card(
              elevation: 4,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(cat["icon"], size: 40),
                  SizedBox(height: 10),
                  Text(cat["name"], style: TextStyle(fontSize: 18)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
