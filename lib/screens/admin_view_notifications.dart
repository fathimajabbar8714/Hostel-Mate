import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AdminViewNotifications extends StatelessWidget {
  const AdminViewNotifications({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Hostel Notifications"),
        backgroundColor: Colors.indigo,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("notifications")
            .orderBy("timestamp", descending: true)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No notifications yet"),
            );
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,

            itemBuilder: (context, index) {

              var data = snapshot.data!.docs[index];

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  leading: const Icon(Icons.notifications),
                  title: Text(data["title"]),
                  subtitle: Text(data["message"]),
                ),
              );
            },
          );
        },
      ),
    );
  }
}