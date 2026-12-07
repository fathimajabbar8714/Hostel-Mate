import 'package:flutter/material.dart';
import 'food_menu_polling_screen.dart';
import 'leave_application_screen.dart';
import 'complaint_screen.dart';
import 'notification_screen.dart';
import 'mess_bill_screen.dart';
import 'academic_details_screen.dart';
import 'student_leave_status_screen.dart';
import 'login_screen.dart';
class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        centerTitle: true,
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
              icon: Icons.restaurant_menu,
              title: 'Food Menu & Polling',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const FoodMenuPollingScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.assignment,
              title: 'Leave Applications',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const StudentLeaveStatusScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.report_problem,
              title: 'Complaint',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ComplaintScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.notifications,
              title: 'Notifications',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NotificationScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.calculate,
              title: 'Mess Bill',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const MessBillScreen(),
                  ),
                );
              },
            ),
            _dashboardCard(
              icon: Icons.school,
              title: 'Academic Details',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AcademicDetailsScreen(),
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
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 42, color: Colors.indigo),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
