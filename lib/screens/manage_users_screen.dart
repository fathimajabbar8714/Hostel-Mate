import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ManageUsersScreen extends StatefulWidget {
  const ManageUsersScreen({super.key});

  @override
  State<ManageUsersScreen> createState() => _ManageUsersScreenState();
}

class _ManageUsersScreenState extends State<ManageUsersScreen> {

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String selectedRole = "student";

  Future<void> addUser() async {

    try {

      if (nameController.text.isEmpty ||
          emailController.text.isEmpty ||
          passwordController.text.isEmpty) {

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Fill all fields")),
        );
        return;
      }

      // CREATE AUTH USER
      UserCredential userCredential =
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      String uid = userCredential.user!.uid;

      // SAVE USER DATA IN FIRESTORE
      await FirebaseFirestore.instance.collection("users").doc(uid).set({

        "name": nameController.text.trim(),
        "email": emailController.text.trim(),
        "role": selectedRole,

      });

      nameController.clear();
      emailController.clear();
      passwordController.clear();

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User created successfully")),
      );

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );

    }
  }

  void showAddUserDialog() {

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text("Add User"),

          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Name",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                    labelText: "Password",
                  ),
                  obscureText: true,
                ),

                const SizedBox(height: 10),

                DropdownButtonFormField(
                  value: selectedRole,
                  decoration: const InputDecoration(
                    labelText: "Role",
                  ),
                  items: const [

                    DropdownMenuItem(
                      value: "student",
                      child: Text("Student"),
                    ),

                    DropdownMenuItem(
                      value: "tutor",
                      child: Text("Tutor"),
                    ),

                    DropdownMenuItem(
                      value: "warden",
                      child: Text("Warden"),
                    ),

                    DropdownMenuItem(
                      value: "college_admin",
                      child: Text("College Admin"),
                    ),

                  ],
                  onChanged: (value) {

                    setState(() {
                      selectedRole = value!;
                    });

                  },
                ),

              ],
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: addUser,
              child: const Text("Add User"),
            ),

          ],
        );
      },
    );
  }

  Future<void> deleteUser(String id) async {

    await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .delete();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Manage Users"),
        backgroundColor: Colors.indigo,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: showAddUserDialog,
        child: const Icon(Icons.add),
      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: FirebaseFirestore.instance
            .collection("users")
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No users found"));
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

                  title: Text(data["name"] ?? "No Name"),

                  subtitle: Text(
                      "${data["email"]}  |  ${data["role"]}"
                  ),

                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),

                    onPressed: () {
                      deleteUser(doc.id);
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