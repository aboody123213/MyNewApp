import 'package:flutter/material.dart';

class AddProductScreen extends StatefulWidget {
  @override
  _AddProductScreenState createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = '';
  String description = '';
  String price = '';

  void saveProduct() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // هنا رح نضيف الكود لاحقاً لإرسال البيانات إلى Firebase
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم حفظ المنتج (ليس فعلياً بعد)!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('إضافة منتج')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'اسم المنتج'),
                validator: (value) =>
                    value!.isEmpty ? 'الرجاء إدخال الاسم' : null,
                onSaved: (value) => name = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'الوصف'),
                onSaved: (value) => description = value!,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'السعر'),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? 'الرجاء إدخال السعر' : null,
                onSaved: (value) => price = value!,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveProduct,
                child: Text('حفظ المنتج'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
