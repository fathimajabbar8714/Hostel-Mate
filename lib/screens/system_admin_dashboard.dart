import 'package:flutter/material.dart';
import 'manage_users_screen.dart';
import 'sys_activity_logs.dart';
import 'system_overview_screen.dart';
import 'sys_role_management.dart';
import 'sys_settings.dart';

class SystemAdminDashboard extends StatelessWidget {
  const SystemAdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('System Admin Dashboard'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E3A8A), // Deep Blue
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFEFF6FF), // Light Blue background
              Color(0xFFDBEAFE),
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
                icon: Icons.people,
                title: 'Manage Users',
                onTap: () { Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ManageUsersScreen(),
                  ),
                );},
              ),
              _dashboardCard(
                icon: Icons.security,
                title: 'Role Management',
                onTap: () { Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SysRoleManagement(),
                  ),
                );},
              ),
              _dashboardCard(
                icon: Icons.bar_chart,
                title: 'System Overview',
                onTap: () { Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SystemOverviewScreen(),
                  ),
                );},
              ),
              _dashboardCard(
                icon: Icons.history,
                title: 'Activity Logs',
                onTap: () { Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SysActivityLogs(),
                  ),
                );},
              ),
              _dashboardCard(
                icon: Icons.settings,
                title: 'System Settings',
                onTap: () { Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SysSettings(),
                  ),
                );},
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
      borderRadius: BorderRadius.circular(16),
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 48,
                color: const Color(0xFF1E3A8A), // Deep Blue icon
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
