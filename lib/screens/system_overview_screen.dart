import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SystemOverviewScreen extends StatelessWidget {
  const SystemOverviewScreen({super.key});

  Future<int> countUsers(String role) async {
    var snapshot = await FirebaseFirestore.instance
        .collection("users")
        .where("role", isEqualTo: role)
        .get();

    return snapshot.docs.length;
  }

  Future<int> countCollection(String collection) async {
    var snapshot =
    await FirebaseFirestore.instance.collection(collection).get();

    return snapshot.docs.length;
  }

  Widget buildCard(String title, Future<int> futureCount, IconData icon) {
    return FutureBuilder<int>(
      future: futureCount,
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }

        return Card(
          elevation: 4,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 40, color: Colors.indigo),
                const SizedBox(height: 10),
                Text(
                  snapshot.data.toString(),
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  title,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("System Overview"),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            buildCard(
              "Total Students",
              countUsers("student"),
              Icons.school,
            ),
            buildCard(
              "Total Tutors",
              countUsers("tutor"),
              Icons.person,
            ),
            buildCard(
              "Total Wardens",
              countUsers("warden"),
              Icons.admin_panel_settings,
            ),
            buildCard(
              "College Admins",
              countUsers("college_admin"),
              Icons.account_balance,
            ),
            buildCard(
              "Complaints",
              countCollection("complaints"),
              Icons.report_problem,
            ),
            buildCard(
              "Leave Applications",
              countCollection("leave_applications"),
              Icons.assignment,
            ),
          ],
        ),
      ),
    );
  }
}