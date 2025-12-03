import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class EditTestScreen extends StatefulWidget {
  final Map tests;

  EditTestScreen({required this.tests});

  @override
  State<EditTestScreen> createState() => _EditTestScreenState();
}

class _EditTestScreenState extends State<EditTestScreen> {
  late TextEditingController name;
  late TextEditingController price;
  late TextEditingController qty;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    name = TextEditingController(text: widget.tests["test_name"]);
    price = TextEditingController(text: widget.tests["price"].toString());
    qty = TextEditingController(
      text: widget.tests["required_quantity"].toString(),
    );
  }

  Future<void> saveChanges() async {
    setState(() => loading = true);

    final body = jsonEncode({
      "test_name": name.text,
      "price": double.tryParse(price.text) ?? 0,
      "required_quantity": int.tryParse(qty.text) ?? 0,
    });
    final res = await ApiService.post(
      "/tests/update/${widget.tests['test_id']}",
      body,
    );

    setState(() => loading = false);

    if (res.statusCode == 200) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Update failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Test")),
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
                onPressed: loading ? null : saveChanges,
                child: loading
                    ? CircularProgressIndicator()
                    : Text("Save Changes", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
