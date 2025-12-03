import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';
import 'add_patient.dart';

class PatientsListScreen extends StatefulWidget {
  @override
  State<PatientsListScreen> createState() => _PatientsListScreenState();
}

class _PatientsListScreenState extends State<PatientsListScreen> {
  bool loading = true;
  List patients = [];

  @override
  void initState() {
    super.initState();
    loadPatients();
  }

  Future<void> loadPatients() async {
    final res = await ApiService.get("/patients/all");

    final data = jsonDecode(res.body);

    setState(() {
      patients = data["data"] ?? [];
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.tealAccent,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddPatientScreen()),
          ).then((value) => loadPatients());
        },
        child: Icon(Icons.add),
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Padding(
              padding: EdgeInsets.all(16),
              child: Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Color(0xFF1A1A1A),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Patients",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    //Table header
                    Row(
                      children: [
                        Expanded(child: Text("Name")),
                        Expanded(child: Text("Age")),
                        Expanded(child: Text("Gender")),
                        Expanded(child: Text("Phone")),
                      ],
                    ),
                    Divider(color: Colors.grey),

                    //Table Rows
                    Expanded(
                      child: ListView.builder(
                        itemCount: patients.length,
                        itemBuilder: (context, index) {
                          final p = patients[index];

                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(child: Text(p["name"])),
                                Expanded(child: Text(p["age"].toString())),
                                Expanded(child: Text(p["gender"])),
                                Expanded(child: Text(p["phone"])),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
