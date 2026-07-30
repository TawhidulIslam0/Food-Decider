import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FireStoreService {
  final CollectionReference foods = FirebaseFirestore.instance.collection('food');

Future<void> addFood(String food) {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null)
  {
    throw Exception("No user logged in");
  }

  return foods.add({
    'food': food,
    'timestamp': Timestamp.now(),
    'uid': user.uid,
  });
}

Stream<QuerySnapshot> getFoodsStream() {
  final user = FirebaseAuth.instance.currentUser;
  
    if (user == null) {
      return const Stream<QuerySnapshot>.empty();
    }

    final foodStream = foods
        .where('uid', isEqualTo: user.uid)
        .orderBy('timestamp', descending: true)
        .snapshots();
    return foodStream;
}
}