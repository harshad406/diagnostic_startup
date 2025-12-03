import 'package:flutter/material.dart';

class SideBar extends StatefulWidget {
  final Function(String) onMenuSelected;

  const SideBar({required this.onMenuSelected});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  bool collapsed = false;
  String active = "Dashboard";

  final menuItems = [
    {"title": "Dashboard", "icon": Icons.dashboard},
    {"title": "Patients", "icon": Icons.people},
    {"title": "Tests", "icon": Icons.biotech},
    {"title": "Bookings", "icon": Icons.event_note},
    {"title": "Reports", "icon": Icons.picture_as_pdf},
    {"title": "Logout", "icon": Icons.logout},
  ];

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250),
      width: collapsed ? 80 : 240,
      decoration: BoxDecoration(
        color: Color(0xFF111111).withOpacity(0.9),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.3), blurRadius: 12),
        ],
      ),
      child: Column(
        children: [
          // Title section
          Row(
            mainAxisAlignment: collapsed
                ? MainAxisAlignment.center
                : MainAxisAlignment.spaceBetween,
            children: [
              if (!collapsed)
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    "Diagnostic Lab",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.tealAccent,
                    ),
                  ),
                ),

              IconButton(
                icon: Icon(
                  collapsed ? Icons.arrow_right : Icons.arrow_left,
                  color: Colors.tealAccent,
                ),
                onPressed: () => setState(() => collapsed = !collapsed),
              ),
            ],
          ),

          SizedBox(height: 20),

          // Menu Items
          ...menuItems.map((item) {
            return InkWell(
              onTap: () {
                setState(() => active = item["title"] as String);
                widget.onMenuSelected(item["title"] as String);
              },
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: AnimatedContainer(
                  duration: Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: collapsed ? 0 : 20,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: active == item["title"]
                        ? Colors.tealAccent.withOpacity(0.15)
                        : Colors.transparent,
                  ),
                  child: Row(
                    children: [
                      Icon(item["icon"] as IconData, color: Colors.tealAccent),

                      if (!collapsed) SizedBox(width: 16),

                      if (!collapsed)
                        Text(
                          item["title"] as String,
                          style: TextStyle(fontSize: 16, color: Colors.white),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }).toList(),
        ],
      ),
    );
  }
}
