import 'package:flutter/material.dart';
import 'package:smart_hostel_management/screens/warden_academic_details.dart';
import 'warden_backlog_details.dart';
import 'warden_food_menu_screen.dart';
import 'warden_notification_screen.dart';
import 'warden_food_count_screen.dart'; // NEW IMPORT
import 'warden_leave_screen.dart';
import 'warden_complaints_screen.dart';
import 'warden_academic_details.dart';
class WardenDashboard extends StatelessWidget {
  const WardenDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Warden Dashboard'),
        backgroundColor: Colors.indigo,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFE3F2FD),
              Color(0xFFBBDEFB),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            children: [

              /// FOOD MENU
              _dashboardCard(
                icon: Icons.restaurant_menu,
                title: 'Food Menu',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WardenFoodMenuScreen(),
                    ),
                  );
                },
              ),

              /// FOOD COUNT (CONNECTED TO FIRESTORE)
              _dashboardCard(
                icon: Icons.people,
                title: 'Food Count',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WardenFoodCountScreen(),
                    ),
                  );
                },
              ),

              /// LEAVE APPLICATIONS
              _dashboardCard(
                icon: Icons.assignment,
                title: 'Leave Applications',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WardenLeaveScreen(),
                    ),
                  );
                },
              ),
              /// COMPLAINTS
              _dashboardCard(
                icon: Icons.report_problem,
                title: 'Complaints',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WardenComplaintsScreen(),
                    ),
                  );
                },
              ),

              /// NOTICE BOARD
              _dashboardCard(
                icon: Icons.notifications,
                title: 'Notice Board',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WardenNotificationScreen(),
                    ),
                  );
                },
              ),

              /// BACKLOG DETAILS
              _dashboardCard(
                icon: Icons.school,
                title: 'Backlog Details',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WardenAcademicDetails(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dashboardCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: Colors.indigo),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPopup(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}