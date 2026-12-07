import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import'package:smart_hostel_management/screens/sys_logger.dart';
class ComplaintScreen extends StatefulWidget {
  const ComplaintScreen({super.key});

  @override
  State<ComplaintScreen> createState() => _ComplaintScreenState();
}

class _ComplaintScreenState extends State<ComplaintScreen> {

  final TextEditingController typeController = TextEditingController();
  final TextEditingController complaintController = TextEditingController();

  Future<void> submitComplaint() async {

    try {

      // Get logged in user
      User? user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("User not logged in")),
        );
        return;
      }

      String email = user.email!;

      // Find student name from users collection
      QuerySnapshot query = await FirebaseFirestore.instance
          .collection("users")
          .where("email", isEqualTo: email)
          .get();

      String studentName = "Unknown";

      if (query.docs.isNotEmpty) {
        studentName = query.docs.first["name"];
      }

      // Save complaint
      await FirebaseFirestore.instance.collection("complaints").add({
        "studentEmail": email,
        "studentName": studentName,
        "type": typeController.text.trim(),
        "complaint": complaintController.text.trim(),
        "status": "pending",
        "timestamp": Timestamp.now(),
      });
      await logActivity(
        action: "Complaint Submitted",
        user: studentName,
        role: "Student",
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Complaint submitted successfully")),
      );

      typeController.clear();
      complaintController.clear();

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error submitting complaint: $e")),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Submit Complaint"),
        backgroundColor: Colors.indigo,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: typeController,
              decoration: const InputDecoration(
                labelText: "Complaint Type",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: complaintController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Complaint Description",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: submitComplaint,
                child: const Text("Submit Complaint"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}