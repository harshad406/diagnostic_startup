import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class PatientDetailsScreen extends StatefulWidget {
  final Map patient;

  PatientDetailsScreen({required this.patient});

  @override
  State<PatientDetailsScreen> createState() => _PatientDetailsScreenState();
}

class _PatientDetailsScreenState extends State<PatientDetailsScreen> {
  late TextEditingController name;
  late TextEditingController age;
  late TextEditingController gender;
  late TextEditingController phone;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    name = TextEditingController(text: widget.patient["name"]);
    age = TextEditingController(text: widget.patient["age"].toString());
    gender = TextEditingController(text: widget.patient["gender"]);
    phone = TextEditingController(text: widget.patient["phone"]);
  }

  Future<void> saveChanges() async {
    setState(() => loading = true);

    final body = jsonEncode({
      "name": name.text,
      "age": int.tryParse(age.text) ?? 0,
      "gender": gender.text,
      "phone": phone.text,
    });

    final res = await ApiService.post(
      "/patients/update/${widget.patient['patient_id']}",
      body,
    );

    setState(() => loading = false);

    if (res.statusCode == 200) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Update failed")));
    }
  }

  Future<void> deletePatient() async {
    setState(() => loading = true);

    final res = await ApiService.get(
      "/patients/delete/${widget.patient['patient_id']}",
    );

    setState(() => loading = false);

    if (res.statusCode == 200) {
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Delete failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Patient Details"),
        actions: [
          IconButton(icon: Icon(Icons.delete), onPressed: deletePatient),
        ],
      ),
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
              buildField("Name", name),
              buildField("Age", age),
              buildField("Gender", gender),
              buildField("Phone", phone),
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

  Widget buildField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16, color: Colors.tealAccent)),
        SizedBox(height: 6),
        TextField(
          controller: controller,
          decoration: InputDecoration(
            filled: true,
            fillColor: Color(0xFF1E1E1E),
            labelText: label,
          ),
        ),
        SizedBox(height: 15),
      ],
    );
  }
}
