import 'package:flutter/material.dart';
import 'admin_view_complaints.dart';
import 'admin_view_notifications.dart';
import 'college_manage_warden_screen.dart';

class CollegeAdminDashboard extends StatelessWidget {
  const CollegeAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('College Admin Dashboard'),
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

            _dashboardCard(
              icon: Icons.report_problem,
              title: 'View Complaints',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdminViewComplaints(),
                  ),
                );
              },
            ),

            _dashboardCard(
              icon: Icons.notifications,
              title: 'View Notifications',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AdminViewNotifications(),
                  ),
                );
              },
            ),

            _dashboardCard(
              icon: Icons.manage_accounts,
              title: 'Manage Warden',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CollegeManageWardenScreen(),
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
}
