import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import'package:smart_hostel_management/screens/sys_logger.dart';
class WardenNotificationScreen extends StatefulWidget {
  const WardenNotificationScreen({super.key});

  @override
  State<WardenNotificationScreen> createState() => _WardenNotificationScreenState();
}

class _WardenNotificationScreenState extends State<WardenNotificationScreen> {

  final TextEditingController titleController = TextEditingController();
  final TextEditingController messageController = TextEditingController();

  Future<void> postNotification() async {

    await FirebaseFirestore.instance.collection("notifications").add({
      "title": titleController.text,
      "message": messageController.text,
      "timestamp": Timestamp.now(),
    });
    await logActivity(
      action: "Notification Posted",
      user: "Warden",
      role: "Warden",
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Notification posted")),
    );

    titleController.clear();
    messageController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Post Notification"),
        backgroundColor: Colors.indigo,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: "Title",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: messageController,
              maxLines: 4,
              decoration: const InputDecoration(
                labelText: "Message",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: postNotification,
                child: const Text("Post Notification"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}