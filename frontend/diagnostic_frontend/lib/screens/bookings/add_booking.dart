import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class AddBookingScreen extends StatefulWidget {
  @override
  State<AddBookingScreen> createState() => _AddBookingScreenState();
}

class _AddBookingScreenState extends State<AddBookingScreen> {
  List patients = [];
  List tests = [];

  String? selectedPatient;
  String? selectedTest;
  DateTime? selectedDate;

  bool loading = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    final p = await ApiService.get("/patients/all");
    final t = await ApiService.get("/tests/all");

    setState(() {
      patients = jsonDecode(p.body)["data"];
      tests = jsonDecode(t.body)["data"];
    });
  }

  Future<void> saveBooking() async {
    if (selectedPatient == null ||
        selectedTest == null ||
        selectedDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("All fields required")));
      return;
    }

    setState(() => loading = true);

    final body = jsonEncode({
      "patient_id": int.parse(selectedPatient!),
      "test_id": int.parse(selectedTest!),
      "booking_date": selectedDate!.toIso8601String(),
    });

    final res = await ApiService.post("/bookings/add", body);

    setState(() => loading = false);

    if (res.statusCode == 200 || res.statusCode == 201) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to add booking")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Add Booking")),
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
              DropdownButtonFormField(
                value: selectedPatient,
                items: patients.map<DropdownMenuItem<String>>((p) {
                  return DropdownMenuItem(
                    value: p["patient_id"].toString(),
                    child: Text(p["name"]),
                  );
                }).toList(),
                onChanged: (v) => setState(() => selectedPatient = v),
                decoration: InputDecoration(labelText: "Select Patient"),
              ),
              SizedBox(height: 15),

              DropdownButtonFormField(
                value: selectedTest,
                items: tests.map<DropdownMenuItem<String>>((t) {
                  return DropdownMenuItem(
                    value: t["test_id"].toString(),
                    child: Text(t["test_name"]),
                  );
                }).toList(),
                onChanged: (v) => setState(() => selectedTest = v),
                decoration: InputDecoration(labelText: "Select Test"),
              ),
              SizedBox(height: 15),

              ElevatedButton(
                onPressed: () async {
                  final date = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2030),
                    initialDate: DateTime.now(),
                  );

                  if (date != null) {
                    setState(() => selectedDate = date);
                  }
                },
                child: Text(
                  selectedDate == null
                      ? "Select Date"
                      : selectedDate.toString().split(" ")[0],
                ),
              ),
              SizedBox(height: 25),

              ElevatedButton(
                onPressed: loading ? null : saveBooking,
                child: loading
                    ? CircularProgressIndicator()
                    : Text("Save Booking", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
