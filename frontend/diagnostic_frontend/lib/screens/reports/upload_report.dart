import 'dart:convert';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class UploadReportScreen extends StatefulWidget {
  @override
  State<UploadReportScreen> createState() => _UploadReportScreenState();
}

class _UploadReportScreenState extends State<UploadReportScreen> {
  List bookings = [];
  String? selectedBooking;
  Uint8List? selectedFile;

  bool loading = false;

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  Future<void> loadBookings() async {
    final res = await ApiService.get("/bookings/all");
    final data = jsonDecode(res.body);

    setState(() {
      bookings = data["data"];
    });
  }

  Future<void> pickFile() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result != null) {
      setState(() {
        selectedFile = result.files.first.bytes;
      });
    }
  }

  Future<void> uploadReport() async {
    if (selectedBooking == null || selectedFile == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Select booking and file")));
      return;
    }

    setState(() => loading = true);

    final base64file = base64Encode(selectedFile!);

    final body = jsonEncode({
      "booking_id": int.parse(selectedBooking!),
      "file_base64": base64file,
      "filename": "report_${DateTime.now().millisecondsSinceEpoch}.pdf",
    });

    final res = await ApiService.post("/reports/upload", body);

    setState(() => loading = false);

    if (res.statusCode == 200 || res.statusCode == 201) {
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Upload failed")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Upload Report")),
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
                value: selectedBooking,
                items: bookings.map<DropdownMenuItem<String>>((b) {
                  return DropdownMenuItem(
                    value: b["booking_id"].toString(),
                    child: Text("${b['patient_name']} - ${b['test_name']}"),
                  );
                }).toList(),
                onChanged: (v) => setState(() => selectedBooking = v),
                decoration: InputDecoration(labelText: "Select Booking"),
              ),

              SizedBox(height: 20),

              ElevatedButton(onPressed: pickFile, child: Text("Select PDF")),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: loading ? null : uploadReport,
                child: loading
                    ? CircularProgressIndicator()
                    : Text("Upload Report", style: TextStyle(fontSize: 18)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
