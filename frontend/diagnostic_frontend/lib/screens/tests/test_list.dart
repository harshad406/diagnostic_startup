import 'dart:convert';
import 'package:flutter/material.dart';
import '../../api/api.dart';
import 'add_test.dart';
import 'edit_test.dart';

class TestsListScreen extends StatefulWidget {
  @override
  State<TestsListScreen> createState() => _TestsListScreenState();
}

class _TestsListScreenState extends State<TestsListScreen> {
  bool loading = true;
  List tests = [];

  @override
  void initState() {
    super.initState();
    loadTests();
  }

  Future<void> loadTests() async {
    final res = await ApiService.get("/tests/all");

    final data = jsonDecode(res.body);

    setState(() {
      tests = data["data"] ?? [];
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
            MaterialPageRoute(builder: (context) => AddTestScreen()),
          ).then((value) => loadTests());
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
                      "Tests",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(child: Text("Test Name")),
                        Expanded(child: Text("Price")),
                        Expanded(child: Text("Required Qty")),
                        Expanded(child: Text("Actions")),
                      ],
                    ),

                    Divider(color: Colors.grey),

                    Expanded(
                      child: ListView.builder(
                        itemCount: tests.length,
                        itemBuilder: (context, index) {
                          final t = tests[index];

                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Expanded(child: Text(t["test_name"])),
                                Expanded(child: Text("₹${t['price']}")),
                                Expanded(
                                  child: Text(
                                    t["required_quantity"].toString(),
                                  ),
                                ),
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
                                                  EditTestScreen(tests: t),
                                            ),
                                          ).then((value) => loadTests());
                                        },
                                      ),
                                      IconButton(
                                        icon: Icon(
                                          Icons.delete,
                                          color: Colors.redAccent,
                                        ),
                                        onPressed: () => deleteTest(t),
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

  Future<void> deleteTest(Map t) async {
    final res = await ApiService.get("/tests/delete/${t['test_id']}");

    if (res.statusCode == 200) {
      loadTests();
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Delete failed")));
    }
  }
}
