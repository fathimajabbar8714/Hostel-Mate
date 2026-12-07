import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smart_hostel_management/screens/sys_logger.dart';

class UpdateBacklogScreen extends StatelessWidget {
  UpdateBacklogScreen({super.key});

  final TextEditingController nameController = TextEditingController();
  final TextEditingController semesterController = TextEditingController();
  final TextEditingController backlogCountController = TextEditingController();
  final TextEditingController subjectsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Backlog Details"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [

            // Student Name
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Student Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Semester
            TextField(
              controller: semesterController,
              decoration: const InputDecoration(
                labelText: "Semester",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Number of Backlogs
            TextField(
              controller: backlogCountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Number of Backlogs",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            // Subjects
            TextField(
              controller: subjectsController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: "Subjects (comma separated)",
                hintText: "Eg: Math, CN, OS",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 24),

            // Save Button
            SizedBox(
              height: 55,
              child: ElevatedButton(
                onPressed: () async {

                  // Save backlog details to Firebase
                  await FirebaseFirestore.instance.collection('backlogs').add({
                    'studentName': nameController.text,
                    'semester': semesterController.text,
                    'backlogCount': backlogCountController.text,
                    'subjects': subjectsController.text,
                    'timestamp': Timestamp.now(),
                  });

                  // Log activity
                  await logActivity(
                    action: "Backlog Details Updated",
                    user: "Tutor",
                    role: "Tutor",
                  );

                  // Success message
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Backlog details saved successfully"),
                    ),
                  );

                  Navigator.pop(context);
                },
                child: const Text(
                  "Save Backlog Details",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}