import 'package:flutter/material.dart';

class StoreOwnerHomeScreen extends StatelessWidget {
  const StoreOwnerHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("واجهة صاحب المتجر"),
      ),
      body: const Center(
        child: Text(
          "أهلاً بك في واجهة صاحب المتجر!",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
