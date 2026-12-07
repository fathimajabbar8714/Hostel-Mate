import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'leave_application_screen.dart';

class StudentLeaveStatusScreen extends StatelessWidget {
  const StudentLeaveStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Leave Applications"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const LeaveApplicationScreen(),
            ),
          );
        },
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("leave_applications")
            .orderBy("timestamp", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No leave applications yet"),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,

            itemBuilder: (context, index) {

              var data = snapshot.data!.docs[index];
              String status = data["status"];

              Icon icon;

              if (status == "approved") {
                icon = const Icon(Icons.thumb_up, color: Colors.green);
              }
              else if (status == "rejected") {
                icon = const Icon(Icons.thumb_down, color: Colors.red);
              }
              else {
                icon = const Icon(Icons.hourglass_empty);
              }

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  title: Text(data["reason"]),
                  subtitle: Text("Status: $status"),
                  trailing: icon,
                ),
              );
            },
          );
        },
      ),
    );
  }
}