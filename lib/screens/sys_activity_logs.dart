import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SysActivityLogs extends StatelessWidget {
  const SysActivityLogs({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Activity Logs"),
        backgroundColor: Colors.indigo,
      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection("activity_logs")
            .orderBy("timestamp", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No activity logs yet"),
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

                  leading: const Icon(
                    Icons.history,
                    color: Colors.indigo,
                  ),

                  title: Text(data["action"] ?? "Unknown Action"),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text("User: ${data["user"] ?? ""}"),
                      Text("Role: ${data["role"] ?? ""}"),

                      if (data["timestamp"] != null)
                        Text(
                          data["timestamp"]
                              .toDate()
                              .toString()
                              .split(".")[0],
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