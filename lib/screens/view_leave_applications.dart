import 'package:flutter/material.dart';

class ViewLeaveApplications extends StatelessWidget {
  const ViewLeaveApplications({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leave Applications"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            _leaveCard(
              name: "Arjun Kumar",
              semester: "Semester 5",
              reason: "Fever and doctor consultation",
              fromDate: "10-02-2026",
              toDate: "12-02-2026",
            ),

            const SizedBox(height: 16),

            _leaveCard(
              name: "Sneha Raj",
              semester: "Semester 3",
              reason: "Family function",
              fromDate: "15-02-2026",
              toDate: "16-02-2026",
            ),

            const SizedBox(height: 16),

            _leaveCard(
              name: "Rahul Menon",
              semester: "Semester 7",
              reason: "Personal reasons",
              fromDate: "20-02-2026",
              toDate: "22-02-2026",
            ),
          ],
        ),
      ),
    );
  }

  // -------- LEAVE CARD UI --------
  Widget _leaveCard({
    required String name,
    required String semester,
    required String reason,
    required String fromDate,
    required String toDate,
  }) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              semester,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              "Reason:",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(reason),

            const SizedBox(height: 10),

            Text(
              "From: $fromDate   To: $toDate",
              style: const TextStyle(
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
