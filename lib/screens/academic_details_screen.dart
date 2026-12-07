import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AcademicDetailsScreen extends StatefulWidget {
  const AcademicDetailsScreen({super.key});

  @override
  State<AcademicDetailsScreen> createState() => _AcademicDetailsScreenState();
}

class _AcademicDetailsScreenState extends State<AcademicDetailsScreen> {

  String selectedSemester = "s1";

  @override
  Widget build(BuildContext context) {

    String email = FirebaseAuth.instance.currentUser!.email!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Academic Details"),
        backgroundColor: Colors.indigo,
      ),

      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection("academic_details")
            .doc(email)
            .get(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.data!.exists) {
            return const Center(
              child: Text("Academic details not updated yet"),
            );
          }

          var data = snapshot.data!.data() as Map<String, dynamic>;

          var semesterData = data[selectedSemester] ?? {};

          return Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                /// STUDENT BASIC INFO

                Text(
                  "Name: ${data["name"]}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "Department: ${data["department"]}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                Text(
                  "Current Semester: ${data["currentSemester"]}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 30),

                /// SEMESTER DROPDOWN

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

                const SizedBox(height: 30),

                /// SGPA DISPLAY

                Text(
                  "SGPA: ${semesterData["sgpa"] ?? "Not Available"}",
                  style: const TextStyle(fontSize: 18),
                ),

                const SizedBox(height: 10),

                /// BACKLOG DISPLAY

                Text(
                  "Backlogs: ${semesterData["backlog"] ?? "Not Available"}",
                  style: const TextStyle(fontSize: 18),
                ),

              ],
            ),
          );
        },
      ),
    );
  }
}