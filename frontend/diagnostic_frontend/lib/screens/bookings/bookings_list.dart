import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';
import 'add_booking.dart';
import 'edit_booking.dart';

class BookingsListScreen extends StatefulWidget {
  @override
  State<BookingsListScreen> createState() => _BookingsListScreenState();
}

class _BookingsListScreenState extends State<BookingsListScreen> {
  bool loading = true;
  List bookings = [];

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  Future<void> loadBookings() async {
    final res = await ApiService.get("/bookings/all");
    final data = jsonDecode(res.body);

    setState(() {
      bookings = data["data"] ?? [];
      loading = false;
    });
  }

  Future<void> deleteBooking(int id) async {
    final res = await ApiService.get("/bookings/delete/$id");
    if (res.statusCode == 200) {
      loadBookings();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Failed to delete booking")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.tealAccent,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddBookingScreen()),
          ).then((value) => loadBookings());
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
                  children: [
                    Text(
                      "Bookings",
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
                        Expanded(child: Text("Status")),
                        Expanded(child: Text("Actions")),
                      ],
                    ),
                    Divider(color: Colors.grey),

                    Expanded(
                      child: ListView.builder(
                        itemCount: bookings.length,
                        itemBuilder: (context, index) {
                          final b = bookings[index];

                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(child: Text(b["patient_name"])),
                                Expanded(child: Text(b["test_name"])),
                                Expanded(child: Text(b["booking_date"])),
                                Expanded(child: Text(b["status"])),
                                Expanded(
                                  child: Row(
                                    children: [
                                      IconButton(
                                        icon: Icon(
                                          Icons.edit,
                                          color: Colors.tealAccent,
                                        ),
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  EditBookingScreen(booking: b),
                                            ),
                                          ).then((value) => loadBookings());
                                        },
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        onPressed: () =>
                                            deleteBooking(b["booking_id"]),
                                      ),
                                    ],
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
}
