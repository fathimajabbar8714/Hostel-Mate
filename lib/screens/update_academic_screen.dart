import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UpdateAcademicScreen extends StatefulWidget {
  const UpdateAcademicScreen({super.key});

  @override
  State<UpdateAcademicScreen> createState() => _UpdateAcademicScreenState();
}

class _UpdateAcademicScreenState extends State<UpdateAcademicScreen> {

  final emailController = TextEditingController();
  final nameController = TextEditingController();
  final deptController = TextEditingController();
  final semesterController = TextEditingController();
  final sgpaController = TextEditingController();
  final backlogController = TextEditingController();

  String selectedSemester = "s1";

  Future<void> updateAcademic() async {

    String email = emailController.text.trim();

    await FirebaseFirestore.instance
        .collection("academic_details")
        .doc(email)
        .set({

      "name": nameController.text,
      "department": deptController.text,
      "currentSemester": semesterController.text,

      selectedSemester: {
        "sgpa": double.parse(sgpaController.text),
        "backlog": int.parse(backlogController.text)
      }

    }, SetOptions(merge: true));

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Academic details updated")),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Academic Details"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: ListView(
          children: [

            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Student Email",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Student Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: deptController,
              decoration: const InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: semesterController,
              decoration: const InputDecoration(
                labelText: "Current Semester",
                border: OutlineInputBorder(),
              ),
            ),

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
              onChanged: (value){
                setState(() {
                  selectedSemester = value!;
                });
              },
            ),

            const SizedBox(height: 15),

            TextField(
              controller: sgpaController,
              decoration: const InputDecoration(
                labelText: "SGPA",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: backlogController,
              decoration: const InputDecoration(
                labelText: "Backlogs",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: updateAcademic,
              child: const Text("Update Academic Details"),
            )

          ],
        ),
      ),
    );
  }
}