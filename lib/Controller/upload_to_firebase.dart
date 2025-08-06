import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class UploadToFirebase with ChangeNotifier {
  final _isUploadingNotifier = ValueNotifier(false);
  ValueListenable<bool> get isUploading => _isUploadingNotifier;
  final User? user = FirebaseAuth.instance.currentUser;
  final int totalLimit = 10;

  // Check if user is premium
  Future<bool> _isUserPremium() async {
    if (user == null) return false;

    try {
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection("Users")
          .doc(user!.uid)
          .get();

      // Check if document exists and has isPremium field set to true
      return userDoc.exists &&
          (userDoc.data() as Map<String, dynamic>?)?['isPremium'] == true;
    } catch (e) {
      print("Error checking premium status: $e");
      return false;
    }
  }

  Future<int> getCurrentUploadCount() async {
    QuerySnapshot snapshot = await FirebaseFirestore.instance
        .collection("URLS")
        .where("uid", isEqualTo: user!.uid)
        .get();
    return snapshot.docs.length;
  }

  Future<void> uploadingAudioImage(
      String audioFilePath, String imagePath, BuildContext context) async {
    // Check premium status first
    bool isPremium = await _isUserPremium();
    log("Is Premium $isPremium");

    // if (!isPremium) {
    //   Navigator.push(
    //     context,
    //     MaterialPageRoute(builder: (context) => const SubscriptionScreen()),
    //   );
    //   print("User is not premium. Upload restricted.");
    //   throw Exception("Premium subscription required to upload content");
    // }

    _isUploadingNotifier.value = true;
    notifyListeners();
    FirebaseStorage storage = FirebaseStorage.instance;
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      int currentCount = await getCurrentUploadCount();
      if (currentCount >= totalLimit) {
        print(
            "Upload limit reached! Cannot upload more than $totalLimit files.");
        _isUploadingNotifier.value = false;
        notifyListeners();
        return;
      }

      // Upload image file
      String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      Reference refImage = storage.ref().child('images/$fileName');
      UploadTask uploadImage = refImage.putFile(File(imagePath));
      await uploadImage;
      String imageUrl = await refImage.getDownloadURL();
      print("Image uploaded: $imageUrl");

      // Upload audio file
      print('Audio Path $audioFilePath');
      fileName = '${DateTime.now().millisecondsSinceEpoch}.mp3';
      Reference refAudio = storage.ref().child('audio_file/$fileName');
      UploadTask uploadAudio = refAudio.putFile(File(audioFilePath));
      await uploadAudio;
      String audioUrl = await refAudio.getDownloadURL();
      print("Audio uploaded: $audioUrl");

      // Upload Urls to Firestore
      CollectionReference collectionRef = firestore.collection("URLS");
      final data = {
        "ImageURL": imageUrl,
        "AudioURL": audioUrl,
        "uid": user!.uid,
        "dateTime": DateTime.now()
      };
      log("Data is $data");
      await collectionRef.add(data);
      print("URLs stored in Firestore");
    } catch (e) {
      print("Error uploading files or storing URLs in Firestore: $e");
      throw e; // Re-throw the exception so calling code can handle it
    } finally {
      _isUploadingNotifier.value = false;
      notifyListeners();
    }
  }

  Future<void> uploadUser(String userName, String email) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    // upload profile
    CollectionReference reference = firestore.collection("Users");
    await reference.doc(FirebaseAuth.instance.currentUser!.uid).set({
      "Username": userName,
      "Email": email,
    });
  }

  Future<void> updateAudioImage(
      String docId, String imagePath, String audioPath) async {
    // Check premium status first
    bool isPremium = await _isUserPremium();
    //
    // if (!isPremium) {
    //   print("User is not premium. Update restricted.");
    //   throw Exception("Premium subscription required to update content");
    // }

    try {
      log("Doc id is $docId image $imagePath audio $audioPath");
      _isUploadingNotifier.value = true;
      notifyListeners();

      FirebaseStorage storage = FirebaseStorage.instance;
      Map<String, dynamic> updateData = {};

      // Upload image only if it's a local file
      if (!imagePath.startsWith("http")) {
        String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
        Reference refImage = storage.ref().child('images/$fileName');
        UploadTask uploadImage = refImage.putFile(File(imagePath));
        await uploadImage;
        String imageUrl = await refImage.getDownloadURL();
        updateData["ImageURL"] = imageUrl;
      } else {
        updateData["ImageURL"] = imagePath;
      }

      // Upload audio only if it's a local file
      if (!audioPath.startsWith("http")) {
        String fileName = '${DateTime.now().millisecondsSinceEpoch}.mp3';
        Reference refAudio = storage.ref().child('audio_file/$fileName');
        UploadTask uploadAudio = refAudio.putFile(File(audioPath));
        await uploadAudio;
        String audioUrl = await refAudio.getDownloadURL();
        updateData["AudioURL"] = audioUrl;
      } else {
        updateData["AudioURL"] = audioPath;
      }

      // Print data before updating Firestore
      print("Updating Firestore with data: $updateData");

      await FirebaseFirestore.instance
          .collection("URLS")
          .doc(docId)
          .update(updateData);
    } catch (e) {
      print("Error updating files: $e");
      throw e; // Re-throw the exception so calling code can handle it
    } finally {
      _isUploadingNotifier.value = false;
      notifyListeners();
    }
  }
}
