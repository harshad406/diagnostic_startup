import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class AddPatientScreen extends StatefulWidget {
  @override
  State<AddPatientScreen> createState() => _AddPatientScreenState();
}

class _AddPatientScreenState extends State<AddPatientScreen> {
  final name = TextEditingController();
  final age = TextEditingController();
  final gender = TextEditingController();
  final phone = TextEditingController();

  bool loading = false;

  Future<void> savePatient() async {
    setState(() => loading = true);

    final body = jsonEncode({
      "name": name.text,
      "age": int.parse(age.text),
      "gender": gender.text,
      "phone": phone.text,
    });

    final res = await ApiService.post("/patients/add", body);

    setState(() => loading = false);

    if (res.statusCode == 201 || res.statusCode == 200) {
      Navigator.pop(context); //back to list
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to add patient")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Patient")),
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
                decoration: InputDecoration(labelText: "Name"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: age,
                decoration: InputDecoration(labelText: "age"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: gender,
                decoration: InputDecoration(labelText: "Gender"),
              ),
              SizedBox(height: 10),
              TextField(
                controller: phone,
                decoration: InputDecoration(labelText: "Phone"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : savePatient,
                child: loading
                    ? CircularProgressIndicator()
                    : Text("Save Patient", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
