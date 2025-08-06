import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class GetFromFirebase {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final User? user = FirebaseAuth.instance.currentUser;

  Stream<List<String>> getImageUrlsFromFirestoreStream() {
    return _firestore
        .collection("URLS")
        .where("uid", isEqualTo: user!.uid)
        .snapshots()
        .map((snapshot) {
      List<String> imageUrls = [];
      snapshot.docs.forEach((doc) {
        imageUrls.add(doc.get("ImageURL"));
      });

      return imageUrls;
    });
  }

  Stream<List<String>> getAudioUrlsFromFirestoreStream() {
    return _firestore
        .collection("URLS")
        .where("uid", isEqualTo: user!.uid)
        .snapshots()
        .map((snapshot) {
      List<String> audioUrls = [];
      snapshot.docs.forEach((doc) {
        audioUrls.add(doc.get("AudioURL"));
      });
      return audioUrls;
    });
  }

  Stream<Map<String, dynamic>> getUserFromFirestore() {
    final User? user = FirebaseAuth.instance.currentUser;
    log("User id is ${user?.uid}");

    if (user != null) {
      return _firestore
          .collection("Users")
          .doc(user.uid)
          .snapshots()
          .map((snapshot) {
        final data = snapshot.data();
        if (data != null) {
          log("User Data: $data"); // This prints all the fields
          return data; // Return full data map
        } else {
          log("No data found for user ${user.uid}");
          return {}; // Return empty map if no data
        }
      });
    } else {
      log("No user is logged in.");
      return const Stream.empty();
    }
  }
}
