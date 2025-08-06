import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({Key? key}) : super(key: key);

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();

  String name = '';
  String description = '';
  double price = 0.0;
  String imageUrl = '';

  Future<void> _addProduct() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      try {
        await FirebaseFirestore.instance.collection('products').add({
          'name': name,
          'description': description,
          'price': price,
          'imageUrl': imageUrl,
          'createdAt': Timestamp.now(),
        });

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ تم إضافة المنتج بنجاح')),
        );

        Navigator.pop(context); // الرجوع للشاشة السابقة
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إضافة منتج جديد")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: const InputDecoration(labelText: "اسم المنتج"),
                onSaved: (value) => name = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'أدخل الاسم' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "الوصف"),
                onSaved: (value) => description = value ?? '',
                validator: (value) =>
                    value == null || value.isEmpty ? 'أدخل الوصف' : null,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "السعر"),
                keyboardType: TextInputType.number,
                onSaved: (value) => price = double.tryParse(value ?? '') ?? 0.0,
                validator: (value) =>
                    value == null || value.isEmpty ? 'أدخل السعر' : null,
              ),
              TextFormField(
                decoration:
                    const InputDecoration(labelText: "رابط الصورة (اختياري)"),
                onSaved: (value) => imageUrl = value ?? '',
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _addProduct,
                child: const Text("إضافة المنتج"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
