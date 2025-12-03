import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../api/api.dart';
import 'upload_report.dart';

class ReportsListScreen extends StatefulWidget {
  @override
  State<ReportsListScreen> createState() => _ReportsListScreenState();
}

class _ReportsListScreenState extends State<ReportsListScreen> {
  bool loading = true;
  List reports = [];

  @override
  void initState() {
    super.initState();
    loadReports();
  }

  Future<void> loadReports() async {
    final res = await ApiService.get("/reports/all");
    final data = jsonDecode(res.body);

    setState(() {
      reports = data["data"] ?? [];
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
            MaterialPageRoute(builder: (context) => UploadReportScreen()),
          ).then((value) => loadReports());
        },
        child: Icon(Icons.upload),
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
                  children: [
                    Text(
                      "Reports",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(child: Text("Patient")),
                        Expanded(child: Text("Test")),
                        Expanded(child: Text("Date")),
                        Expanded(child: Text("Report")),
                      ],
                    ),
                    Divider(color: Colors.grey),

                    Expanded(
                      child: ListView.builder(
                        itemCount: reports.length,
                        itemBuilder: (context, index) {
                          final r = reports[index];

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(child: Text(r["patient_name"])),
                                Expanded(child: Text(r["test_name"])),
                                Expanded(child: Text(r["uploaded_date"])),
                                Expanded(
                                  child: InkWell(
                                    onTap: () => openReport(r["file_url"]),
                                    child: Text(
                                      "View PDF",
                                      style: TextStyle(
                                        color: Colors.tealAccent,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ),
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

  void openReport(String url) {
    // Flutter Web can open in browser
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => reportViewer(url)),
    );
  }

  Widget reportViewer(String url) {
    return Scaffold(
      appBar: AppBar(title: Text("Report")),
      body: Center(
        child: TextButton(
          onPressed: () {
            // open in browser
            launchUrl(Uri.parse(url));
          },
          child: Text("Open PDF", style: TextStyle(fontSize: 22)),
        ),
      ),
    );
  }
}
