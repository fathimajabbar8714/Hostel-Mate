import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WardenLeaveScreen extends StatelessWidget {
  const WardenLeaveScreen({super.key});

  Future<void> updateStatus(String id, String status) async {
    await FirebaseFirestore.instance
        .collection("leave_applications")
        .doc(id)
        .update({"status": status});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leave Requests"),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("leave_applications")
            .snapshots(),
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No leave applications yet"),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {

              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  title: Text(data["reason"] ?? "No reason"),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Student: ${data["studentName"] ?? "Unknown"}"
                      ),
                      Text(
                          "From: ${data["fromDate"].toDate().toString().split(' ')[0]}"
                      ),
                      Text(
                          "To: ${data["toDate"].toDate().toString().split(' ')[0]}"
                      ),
                      Text("Status: ${data["status"]}"),
                    ],
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      IconButton(
                        icon: const Icon(Icons.thumb_up, color: Colors.green),
                        onPressed: () {
                          updateStatus(doc.id, "approved");
                        },
                      ),

                      IconButton(
                        icon: const Icon(Icons.thumb_down, color: Colors.red),
                        onPressed: () {
                          updateStatus(doc.id, "rejected");
                        },
                      ),

                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}