import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Screens
import 'dashboard/overview_screen.dart';
import 'patients/patients_list.dart';
import 'tests/test_list.dart';
import 'bookings/bookings_list.dart';
import 'reports/reports_list.dart';

// Sidebar
import '../widgets/sidebar.dart';

class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String currentPage = "Dashboard";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D0D0D),
      body: Row(
        children: [
          // ===================== SIDEBAR =====================
          SideBar(
            onMenuSelected: (page) async {
              if (page == "Logout") {
                await logout();
                return;
              }
              setState(() => currentPage = page);
            },
          ),

          // ===================== MAIN UI =====================
          Expanded(
            child: Column(
              children: [
                // ----------------- AppBar -----------------
                Container(
                  height: 60,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Color(0xFF111111),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.tealAccent.withOpacity(0.15),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // PAGE TITLE
                      Text(
                        currentPage,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.tealAccent,
                        ),
                      ),

                      // PROFILE ICON (looks premium)
                      Icon(
                        Icons.account_circle,
                        color: Colors.tealAccent,
                        size: 32,
                      ),
                    ],
                  ),
                ),

                // ----------------- Body Content -----------------
                Expanded(
                  child: AnimatedSwitcher(
                    duration: Duration(milliseconds: 250),
                    child: getPage(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ===================== PAGE SWITCHER =====================
  Widget getPage() {
    switch (currentPage) {
      case "Patients":
        return PatientsListScreen();

      case "Tests":
        return TestsListScreen();

      case "Bookings":
        return BookingsListScreen();

      case "Reports":
        return ReportsListScreen();

      default:
        return OverviewScreen();
    }
  }

  // ===================== LOGOUT =====================
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("token");

    Navigator.pushReplacementNamed(context, "/login");
  }
}
