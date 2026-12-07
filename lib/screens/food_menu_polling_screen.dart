import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FoodMenuPollingScreen extends StatefulWidget {
  const FoodMenuPollingScreen({super.key});

  @override
  State<FoodMenuPollingScreen> createState() => _FoodMenuPollingScreenState();
}

class _FoodMenuPollingScreenState extends State<FoodMenuPollingScreen> {

  bool breakfast = false;
  bool lunch = false;
  bool dinner = false;

  Future<void> submitPoll() async {

    String today = DateTime.now().toIso8601String().split("T")[0];
    String uid = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection("food_poll")
        .doc("$uid-$today")
        .set({
      "userId": uid,
      "date": today,
      "breakfast": breakfast,
      "lunch": lunch,
      "dinner": dinner,
      "timestamp": Timestamp.now(),
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Polling submitted")),
    );
  }

  @override
  Widget build(BuildContext context) {

    String today = DateTime.now().toIso8601String().split("T")[0];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Food Menu"),
      ),

      body: FutureBuilder<DocumentSnapshot>(
        future: FirebaseFirestore.instance
            .collection("food_menu")
            .doc(today)
            .get(),

        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("Menu not updated yet"),
            );
          }

          var data = snapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// BREAKFAST
                Text(
                  "Breakfast: ${data['breakfast']}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                Row(
                  children: [

                    Checkbox(
                      value: breakfast,
                      onChanged: (value) {
                        setState(() {
                          breakfast = value!;
                        });
                      },
                    ),

                    const Text("Yes"),
                  ],
                ),

                const SizedBox(height: 20),

                /// LUNCH
                Text(
                  "Lunch: ${data['lunch']}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                Row(
                  children: [

                    Checkbox(
                      value: lunch,
                      onChanged: (value) {
                        setState(() {
                          lunch = value!;
                        });
                      },
                    ),

                    const Text("Yes"),
                  ],
                ),

                const SizedBox(height: 20),

                /// DINNER
                Text(
                  "Dinner: ${data['dinner']}",
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                Row(
                  children: [

                    Checkbox(
                      value: dinner,
                      onChanged: (value) {
                        setState(() {
                          dinner = value!;
                        });
                      },
                    ),

                    const Text("Yes"),
                  ],
                ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: submitPoll,
                    child: const Text("Submit Poll"),
                  ),
                )

              ],
            ),
          );
        },
      ),
    );
  }
}