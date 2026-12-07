import 'package:cloud_firestore/cloud_firestore.dart';

Future<void> logActivity({
  required String action,
  required String user,
  required String role,
}) async {

  await FirebaseFirestore.instance.collection("activity_logs").add({
    "action": action,
    "user": user,
    "role": role,
    "timestamp": Timestamp.now(),
  });

}