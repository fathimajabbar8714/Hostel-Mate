import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class WardenFoodCountScreen extends StatelessWidget {
  const WardenFoodCountScreen({super.key});

  @override
  Widget build(BuildContext context) {

    String today = DateTime.now().toIso8601String().split("T")[0];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Food Count"),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("food_poll")
            .where("date", isEqualTo: today)
            .snapshots(),

        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          int breakfastCount = 0;
          int lunchCount = 0;
          int dinnerCount = 0;

          for (var doc in snapshot.data!.docs) {

            var data = doc.data() as Map<String, dynamic>;

            if (data["breakfast"] == true) breakfastCount++;
            if (data["lunch"] == true) lunchCount++;
            if (data["dinner"] == true) dinnerCount++;
          }

          return Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              children: [

                _countCard("Breakfast Count", breakfastCount),
                _countCard("Lunch Count", lunchCount),
                _countCard("Dinner Count", dinnerCount),

              ],
            ),
          );
        },
      ),
    );
  }

  Widget _countCard(String title, int count) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            Text(
              count.toString(),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),

          ],
        ),
      ),
    );
  }
}