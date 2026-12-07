import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WardenAcademicDetails extends StatefulWidget {
  const WardenAcademicDetails({super.key});

  @override
  State<WardenAcademicDetails> createState() => _WardenAcademicDetailsState();
}

class _WardenAcademicDetailsState extends State<WardenAcademicDetails> {

  final emailController = TextEditingController();
  String selectedSemester = "s1";

  Map<String, dynamic>? studentData;

  Future<void> fetchStudent() async {

    var doc = await FirebaseFirestore.instance
        .collection("academic_details")
        .doc(emailController.text.trim())
        .get();

    if (doc.exists) {
      setState(() {
        studentData = doc.data();
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Student not found")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Backlog Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Enter Student Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: fetchStudent,
              child: const Text("Search"),
            ),

            const SizedBox(height: 25),

            if (studentData != null) ...[

              Text("Name: ${studentData!["name"]}"),
              Text("Department: ${studentData!["department"]}"),
              Text("Current Semester: ${studentData!["currentSemester"]}"),

              const SizedBox(height: 20),

              DropdownButtonFormField(
                value: selectedSemester,
                decoration: const InputDecoration(
                  labelText: "Select Semester",
                  border: OutlineInputBorder(),
                ),
                items: const [
                  DropdownMenuItem(value: "s1", child: Text("S1")),
                  DropdownMenuItem(value: "s2", child: Text("S2")),
                  DropdownMenuItem(value: "s3", child: Text("S3")),
                  DropdownMenuItem(value: "s4", child: Text("S4")),
                  DropdownMenuItem(value: "s5", child: Text("S5")),
                  DropdownMenuItem(value: "s6", child: Text("S6")),
                  DropdownMenuItem(value: "s7", child: Text("S7")),
                  DropdownMenuItem(value: "s8", child: Text("S8")),
                ],
                onChanged: (value) {
                  setState(() {
                    selectedSemester = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              Text(
                "SGPA: ${studentData![selectedSemester]?["sgpa"] ?? "Not Available"}",
              ),

              Text(
                "Backlogs: ${studentData![selectedSemester]?["backlog"] ?? "Not Available"}",
              ),

            ]

          ],
        ),
      ),
    );
  }
}