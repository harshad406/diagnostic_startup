import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class AddTestScreen extends StatefulWidget {
  @override
  State<AddTestScreen> createState() => _AddTestScreenState();
}

class _AddTestScreenState extends State<AddTestScreen> {
  final name = TextEditingController();
  final price = TextEditingController();
  final qty = TextEditingController();
  bool loading = false;

  Future<void> saveTest() async {
    setState(() => loading = true);

    final body = jsonEncode({
      "test_name": name.text,
      "price": double.tryParse(qty.text) ?? 0,
      "required_quantity": int.tryParse(qty.text) ?? 0,
    });

    final res = await ApiService.post("/tests/add", body);

    setState(() => loading = false);

    if (res.statusCode == 200 || res.statusCode == 201) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to add test")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add text")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              TextField(
                controller: name,
                decoration: InputDecoration(labelText: "Test Name"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: price,
                decoration: InputDecoration(labelText: "Price"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: qty,
                decoration: InputDecoration(labelText: "Required Quantity"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : saveTest,
                child: loading
                    ? CircularProgressIndicator()
                    : Text("Save Test", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
