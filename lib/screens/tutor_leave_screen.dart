import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class TutorLeaveScreen extends StatelessWidget {
  const TutorLeaveScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Student Leave Applications"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("leave_applications")
            .orderBy("fromDate", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,

            itemBuilder: (context, index) {

              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  title: Text(data["reason"]),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [


                      Text("Student: ${data["studentName"] ?? "Unknown"}"),

                      Text(
                          "From: ${data["fromDate"].toDate().toString().split(' ')[0]}"),

                      Text(
                          "To: ${data["toDate"].toDate().toString().split(' ')[0]}"),

                      Text("Status: ${data["status"]}"),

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