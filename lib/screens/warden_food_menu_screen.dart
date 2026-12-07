import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import'package:smart_hostel_management/screens/sys_logger.dart';
class WardenFoodMenuScreen extends StatefulWidget {
  const WardenFoodMenuScreen({super.key});

  @override
  State<WardenFoodMenuScreen> createState() => _WardenFoodMenuScreenState();
}

class _WardenFoodMenuScreenState extends State<WardenFoodMenuScreen> {

  final TextEditingController breakfastController = TextEditingController();
  final TextEditingController lunchController = TextEditingController();
  final TextEditingController dinnerController = TextEditingController();

  final TextEditingController breakfastPriceController = TextEditingController();
  final TextEditingController lunchPriceController = TextEditingController();
  final TextEditingController dinnerPriceController = TextEditingController();

  Future<void> updateMenu() async {

    String breakfast = breakfastController.text.trim();
    String lunch = lunchController.text.trim();
    String dinner = dinnerController.text.trim();

    String breakfastPrice = breakfastPriceController.text.trim();
    String lunchPrice = lunchPriceController.text.trim();
    String dinnerPrice = dinnerPriceController.text.trim();

    if (breakfast.isEmpty ||
        lunch.isEmpty ||
        dinner.isEmpty ||
        breakfastPrice.isEmpty ||
        lunchPrice.isEmpty ||
        dinnerPrice.isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Enter all fields")),
      );
      return;
    }

    String today = DateTime.now().toIso8601String().split("T")[0];

    /// Update food menu
    await FirebaseFirestore.instance
        .collection("food_menu")
        .doc(today)
        .set({
      "breakfast": breakfast,
      "lunch": lunch,
      "dinner": dinner,
      "date": Timestamp.now(),
    });

    /// Update meal prices
    await FirebaseFirestore.instance
        .collection("meal_settings")
        .doc("daily_meal")
        .set({
      "breakfastPrice": int.parse(breakfastPrice),
      "lunchPrice": int.parse(lunchPrice),
      "dinnerPrice": int.parse(dinnerPrice),
    });
    await logActivity(
      action: "Food Menu Updated",
      user: "Warden",
      role: "Warden",
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Menu and Prices Updated")),
    );

    breakfastController.clear();
    lunchController.clear();
    dinnerController.clear();

    breakfastPriceController.clear();
    lunchPriceController.clear();
    dinnerPriceController.clear();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Food Menu"),
        backgroundColor: Colors.indigo,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              /// BREAKFAST
              TextField(
                controller: breakfastController,
                decoration: const InputDecoration(
                  labelText: "Breakfast Menu",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: breakfastPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Breakfast Price",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              /// LUNCH
              TextField(
                controller: lunchController,
                decoration: const InputDecoration(
                  labelText: "Lunch Menu",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: lunchPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Lunch Price",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              /// DINNER
              TextField(
                controller: dinnerController,
                decoration: const InputDecoration(
                  labelText: "Dinner Menu",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: dinnerPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Dinner Price",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: updateMenu,
                  child: const Text("Save Menu"),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}