import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MessBillScreen extends StatelessWidget {
  const MessBillScreen({super.key});

  @override
  Widget build(BuildContext context) {

    String studentEmail = FirebaseAuth.instance.currentUser!.email!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mess Bill"),
        backgroundColor: Colors.indigo,
      ),

      body: FutureBuilder(
        future: calculateBill(studentEmail),
        builder: (context, snapshot) {

          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          Map bill = snapshot.data as Map;

          return Center(
            child: Card(
              margin: const EdgeInsets.all(20),
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Text("Breakfast Count: ${bill["breakfastCount"]}"),
                    Text("Lunch Count: ${bill["lunchCount"]}"),
                    Text("Dinner Count: ${bill["dinnerCount"]}"),

                    const SizedBox(height: 20),

                    Text(
                      "Total Mess Bill: ₹${bill["total"]}",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<Map> calculateBill(String email) async {

    var pollSnapshot = await FirebaseFirestore.instance
        .collection("food_polling")
        .where("studentEmail", isEqualTo: email)
        .get();

    int breakfastCount = 0;
    int lunchCount = 0;
    int dinnerCount = 0;

    for (var doc in pollSnapshot.docs) {

      var data = doc.data();

      if (data["breakfast"] == true) breakfastCount++;
      if (data["lunch"] == true) lunchCount++;
      if (data["dinner"] == true) dinnerCount++;
    }

    var priceDoc = await FirebaseFirestore.instance
        .collection("meal_settings")
        .doc("daily_meal")
        .get();

    var price = priceDoc.data()!;

    int breakfastPrice = price["breakfastPrice"];
    int lunchPrice = price["lunchPrice"];
    int dinnerPrice = price["dinnerPrice"];

    int total = (breakfastCount * breakfastPrice) +
        (lunchCount * lunchPrice) +
        (dinnerCount * dinnerPrice);

    return {
      "breakfastCount": breakfastCount,
      "lunchCount": lunchCount,
      "dinnerCount": dinnerCount,
      "total": total
    };
  }
}