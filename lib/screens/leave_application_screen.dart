import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import'package:smart_hostel_management/screens/sys_logger.dart';
class LeaveApplicationScreen extends StatefulWidget {
  const LeaveApplicationScreen({super.key});

  @override
  State<LeaveApplicationScreen> createState() => _LeaveApplicationScreenState();
}

class _LeaveApplicationScreenState extends State<LeaveApplicationScreen> {

  final TextEditingController reasonController = TextEditingController();

  DateTime? fromDate;
  DateTime? toDate;

  Future<void> pickFromDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        fromDate = picked;
      });
    }
  }

  Future<void> pickToDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() {
        toDate = picked;
      });
    }
  }

  Future<void> submitLeave() async {

    if (reasonController.text.isEmpty || fromDate == null || toDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    try {

      String email = FirebaseAuth.instance.currentUser!.email!;

      /// get student name from users collection
      var userQuery = await FirebaseFirestore.instance
          .collection("users")
          .where("email", isEqualTo: email)
          .get();

      String name = "Student";

      if (userQuery.docs.isNotEmpty) {
        name = userQuery.docs.first["name"];
      }

      await FirebaseFirestore.instance
          .collection("leave_applications")
          .add({

        "studentEmail": email,
        "studentName": name,
        "reason": reasonController.text,
        "fromDate": Timestamp.fromDate(fromDate!),
        "toDate": Timestamp.fromDate(toDate!),
        "status": "pending",
        "timestamp": Timestamp.now(),

      });
      await logActivity(
        action: "Leave Application Submitted",
        user: "student",
        role: "student",
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Leave submitted successfully")),
      );

      reasonController.clear();

      setState(() {
        fromDate = null;
        toDate = null;
      });

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Leave Application"),
        backgroundColor: Colors.indigo,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: reasonController,
              decoration: const InputDecoration(
                labelText: "Reason",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: pickFromDate,
                child: Text(
                  fromDate == null
                      ? "Select From Date"
                      : "From: ${fromDate!.toString().split(' ')[0]}",
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: pickToDate,
                child: Text(
                  toDate == null
                      ? "Select To Date"
                      : "To: ${toDate!.toString().split(' ')[0]}",
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitLeave,
                child: const Text("Submit Leave"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}