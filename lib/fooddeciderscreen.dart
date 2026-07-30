import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'feature_flags.dart';
import 'auth_page.dart';

class FoodDeciderScreen extends StatefulWidget {
  const FoodDeciderScreen({super.key});

  @override
  State<FoodDeciderScreen> createState() => _FoodDeciderScreenState();
}

class _FoodDeciderScreenState extends State<FoodDeciderScreen> {
  final TextEditingController _foodController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  String? _selectedFood;

  /// ✅ Add a food item to Firestore under the current user
  Future<void> _addFood() async {
    final user = _auth.currentUser;
    final foodName = _foodController.text.trim();

    if (user == null) {
      debugPrint("❌ No user signed in");
      return;
    }

    if (foodName.isEmpty) {
      debugPrint("⚠️ Food name is empty");
      return;
    }

    try {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('foods')
          .add({'name': foodName, 'createdAt': FieldValue.serverTimestamp()});

      _foodController.clear();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('✅ Food added successfully!')),
        );
      }
    } catch (e) {
      debugPrint("🔥 Firestore write error: $e");
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('❌ Failed to add food: $e')),
        );
      }
    }
  }

  /// ✅ Delete a food item
  Future<void> _deleteFood(String id) async {
    final user = _auth.currentUser;
    if (user == null) return;

    try {
      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('foods')
          .doc(id)
          .delete();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('🗑️ Food deleted!')),
        );
      }
    } catch (e) {
      debugPrint("🔥 Delete error: $e");
    }
  }

  /// ✅ Randomly select a food
  void _randomizeFood(List<QueryDocumentSnapshot> foods) {
    if (foods.isEmpty) return;
    foods.shuffle();
    setState(() {
      _selectedFood = foods.first['name'];
    });
  }

  /// ✅ Log out user
  Future<void> _logout() async {
    await _auth.signOut();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const AuthPage()),
      );
    }
  }

  /// Dialog for adding a food item
  void _openAddFoodDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add a Food"),
        content: TextField(
          controller: _foodController,
          decoration: const InputDecoration(
            hintText: "Enter food name",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              await _addFood();
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = _auth.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food Decider',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF4B2E83),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            tooltip: 'Logout',
            onPressed: _logout,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFDAD4EC), Color(0xFFF3E7E9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 30),

              // 🧠 Logo
              Image.asset(
                'assets/images/logo.png',
                height: 100,
              ),

              const SizedBox(height: 20),

              // 🍽️ Randomized Food Result
              if (_selectedFood != null)
                Card(
                  elevation: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Text(
                      "You should eat: $_selectedFood",
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                ),

              const SizedBox(height: 10),

              // 🧾 Food List
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: _firestore
                      .collection('users')
                      .doc(user?.uid)
                      .collection('foods')
                      .orderBy('createdAt', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    final foods = snapshot.data?.docs ?? [];

                    if (foods.isEmpty) {
                      return const Center(
                        child: Text(
                          "No foods added yet.",
                          style: TextStyle(color: Colors.black54, fontSize: 16),
                        ),
                      );
                    }

                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: foods.length,
                      itemBuilder: (context, index) {
                        final food = foods[index];
                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            title: Text(food['name']),
                            trailing: enableDeleteButton
                                ? IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _deleteFood(food.id),
                                  )
                                : null,
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

      // ⚡ Floating Action Buttons
      floatingActionButton: SpeedDial(
        icon: Icons.menu,
        activeIcon: Icons.close,
        backgroundColor: const Color(0xFF4B2E83),
        overlayColor: Colors.black,
        overlayOpacity: 0.4,
        spacing: 12,
        spaceBetweenChildren: 12,
        children: [
          SpeedDialChild(
            child: const Icon(Icons.add),
            label: "Add Food",
            onTap: _openAddFoodDialog,
          ),
          if (enableRandomizeButton)
            SpeedDialChild(
              child: const Icon(Icons.shuffle),
              label: "Randomize",
              onTap: () async {
                final snapshot = await _firestore
                    .collection('users')
                    .doc(user?.uid)
                    .collection('foods')
                    .get();
                _randomizeFood(snapshot.docs);
              },
            ),
        ],
      ),
    );
  }
}
