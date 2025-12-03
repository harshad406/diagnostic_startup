import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';

class EditBookingScreen extends StatefulWidget {
  final Map booking;

  EditBookingScreen({required this.booking});

  @override
  State<EditBookingScreen> createState() => _EditBookingScreenState();
}

class _EditBookingScreenState extends State<EditBookingScreen> {
  bool loading = false;
  String? status;

  @override
  void initState() {
    super.initState();
    status = widget.booking["status"];
  }

  Future<void> updateBooking() async {
    setState(() => loading = true);

    final body = jsonEncode({"status": status});

    final res = await ApiService.post(
      "/bookings/update/${widget.booking['booking_id']}",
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Booking")),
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
                value: status,
                items: ["Pending", "Completed"]
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) => setState(() => status = v),
                decoration: InputDecoration(labelText: "Status"),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : updateBooking,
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
