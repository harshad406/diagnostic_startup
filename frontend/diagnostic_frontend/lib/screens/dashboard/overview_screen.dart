import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';
import 'package:fl_chart/fl_chart.dart';

class OverviewScreen extends StatefulWidget {
  @override
  State<OverviewScreen> createState() => _OverviewScreenState();
}

class _OverviewScreenState extends State<OverviewScreen> {
  bool loading = true;
  Map<String, dynamic> overview = {};
  List<Map<String, dynamic>> last7days = [];

  @override
  void initState() {
    super.initState();
    loadAnalytics();
  }

  Future<void> loadAnalytics() async {
    final res1 = await ApiService.get("/analytics/overview");
    final res2 = await ApiService.get("/anaytics/last7days");

    setState(() {
      overview = jsonDecode(res1.body)["data"] ?? {};
      last7days = List<Map<String, dynamic>>.from(
        jsonDecode(res2.body)["data"] ?? [],
      );
      loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          //Cards Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              buildCard("Patients", overview["total_patients"].toString()),
              buildCard("Bookings", overview["total_bookings"].toString()),
              buildCard("Completed", overview["completed_bookings"].toString()),
              buildCard("Pending", overview["pending_bookings"].toString()),
              buildCard("Revenue", "₹${overview['revenue']}"),
            ],
          ),

          SizedBox(height: 30),

          //Graph
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Color(0xFF1A1A1A),
              borderRadius: BorderRadius.circular(12),
            ),
            height: 300,
            child: LineChart(
              LineChartData(
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                titlesData: FlTitlesData(show: true),
                lineBarsData: [
                  LineChartBarData(
                    spots: last7days
                        .asMap()
                        .entries
                        .map(
                          (e) => FlSpot(
                            e.key.toDouble(),
                            double.parse(e.value["count"].toString()),
                          ),
                        )
                        .toList(),
                    isCurved: true,
                    barWidth: 3,
                    color: Colors.tealAccent,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildCard(String title, String value) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
        margin: EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1E1E1E).withOpacity(0.9),
              Color(0xFF111111).withOpacity(0.7),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.tealAccent.withOpacity(0.3)),
          boxShadow: [
            BoxShadow(blurRadius: 10, color: Colors.black.withOpacity(0.4)),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Colors.tealAccent,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 8),
            Text(
              value,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
