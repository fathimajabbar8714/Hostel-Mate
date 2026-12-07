import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import'package:smart_hostel_management/screens/sys_logger.dart';
class CollegeManageWardenScreen extends StatefulWidget {
  const CollegeManageWardenScreen({super.key});

  @override
  State<CollegeManageWardenScreen> createState() => _CollegeManageWardenScreenState();
}

class _CollegeManageWardenScreenState extends State<CollegeManageWardenScreen> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  Future<void> addWarden() async {

    if (nameController.text.isEmpty || emailController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter all fields")),
      );
      return;
    }

    await FirebaseFirestore.instance.collection("users").add({
      "name": nameController.text,
      "email": emailController.text,
      "role": "warden",
    });
    await logActivity(
      action: "Warden Account Updated",
      user: "College Admin",
      role: "Admin",
    );
    nameController.clear();
    emailController.clear();

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Warden added successfully")),
    );
  }

  void showAddDialog() {

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text("Add Warden"),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Name"),
              ),

              TextField(
                controller: emailController,
                decoration: const InputDecoration(labelText: "Email"),
              ),

            ],
          ),

          actions: [

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: addWarden,
              child: const Text("Add"),
            ),

          ],
        );
      },
    );
  }

  Future<void> deleteWarden(String id) async {

    await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .delete();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Wardens"),
        backgroundColor: Colors.indigo,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .where("role", isEqualTo: "warden")
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No wardens added"));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,

            itemBuilder: (context, index) {

              var doc = snapshot.data!.docs[index];
              var data = doc.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(10),

                child: ListTile(
                  leading: const Icon(Icons.person),

                  title: Text(data["name"] ?? "No name"),

                  subtitle: Text(data["email"] ?? "No email"),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      deleteWarden(doc.id);
                    },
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