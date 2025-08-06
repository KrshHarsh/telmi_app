import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:tellme/Controller/get_from_firebase.dart';
import 'package:tellme/Screens/personalize_screen.dart';

import '../Customs/build_icon_item.dart';
import '../Utils/Constants/MyColors.dart';
import '../Utils/audio_player.dart';

class UploadedDataShow extends StatefulWidget {
  const UploadedDataShow({super.key});

  @override
  State<UploadedDataShow> createState() => _UploadedDataShowState();
}

class _UploadedDataShowState extends State<UploadedDataShow> {
  GetFromFirebase getFromFirebase = GetFromFirebase();
  Stream<List<String>>? imagesUrlsStream;
  Stream<List<String>>? audioUrlsStream;

  @override
  void initState() {
    super.initState();
    imagesUrlsStream = getFromFirebase.getImageUrlsFromFirestoreStream();
    audioUrlsStream = getFromFirebase.getAudioUrlsFromFirestoreStream();
  }

  @override
  Widget build(BuildContext context) {
    final User? user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, "/personalizePage");
            },
            icon: const Padding(
              padding: EdgeInsets.all(20.0),
              child: Icon(Icons.add),
            ),
            color: Colors.white,
            iconSize: 30,
          )
        ],
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shadowColor: const Color(0x80FFFFFF),
        elevation: 0,
      ),
      body: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection("URLS")
              .where("uid", isEqualTo: user?.uid)
              .orderBy("dateTime", descending: false)
              .snapshots(),
          builder: (builder, data) {
            if (data.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  color: Colors.white,
                ),
              );
            } else if (data.hasError) {
              log("error ${data.error}");
              return Text('Error: ${data.error}');
            } else {
              final urlData = data.data!.docs;
              return Container(
                decoration:
                    BoxDecoration(gradient: Mycolors.backgroundGradient),
                child: Padding(
                  padding: EdgeInsets.only(
                      top: MediaQuery.of(context).size.height * 0.15,
                      left: 20,
                      right: 20),
                  child: Center(
                    child: InteractiveViewer(
                      panAxis: PanAxis.free,
                      child: GridView.builder(
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4, // Number of columns in the grid
                          crossAxisSpacing: 0, // Space between columns
                          mainAxisSpacing: 0, // Space between rows
                          childAspectRatio: 1, // Aspect ratio of each item
                        ),
                        itemCount: urlData.length,
                        itemBuilder: (context, index) {
                          final imageData = urlData[index]["ImageURL"];
                          final audioData = urlData[index]["AudioURL"];
                          log("Audio data $audioData image data $imageData");
                          return GestureDetector(
                            onTap: () async {
                              AudioPlayerClass().playAudio(context, audioData);
                            },
                            onLongPress: () async {
                              final result = await showMenu(
                                context: context,
                                position: const RelativeRect.fromLTRB(
                                    100, 200, 100, 100), // Adjust menu position
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                items: [
                                  const PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit,
                                            color: Colors.blue), // Edit Icon
                                        SizedBox(width: 10),
                                        Text("Edit",
                                            style: TextStyle(fontSize: 16)),
                                      ],
                                    ),
                                  ),
                                  const PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(Icons.delete,
                                            color: Colors.red), // Delete Icon
                                        SizedBox(width: 10),
                                        Text("Delete",
                                            style: TextStyle(fontSize: 16)),
                                      ],
                                    ),
                                  ),
                                ],
                              );

                              if (result != null) {
                                String documentId =
                                    urlData[index].id; // Get document ID

                                print("User selected: $result");
                                if (result == 'edit') {
                                  log("Image data is $imageData and audio is $audioData");
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (builder) =>
                                              PersonalizeScreen(
                                                docId: documentId,
                                                existingImagePath: imageData,
                                                existingAudioPath: audioData,
                                              )));
                                } else if (result == 'delete') {
                                  await FirebaseFirestore.instance
                                      .collection("URLS")
                                      .doc(documentId)
                                      .delete();
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                        content: Text("Deleted successfully"),
                                        backgroundColor: Colors.red),
                                  );
                                }
                              }
                            },
                            child: BuildIconItem().buildIconItem(imageData),
                          );
                        },
                      ),
                    ),
                  ),
                ),
              );
            }
          }),
    );
    //   StreamBuilder(
    //   stream: imagesUrlsStream,
    //   builder: (context, imagesSnapshot) {
    //     if (imagesSnapshot.connectionState == ConnectionState.waiting) {
    //       return const Center(
    //         child: CircularProgressIndicator(color: Colors.white,),
    //       );
    //     } else if (imagesSnapshot.hasError) {
    //       return Text('Error: ${imagesSnapshot.error}');
    //     } else {
    //       return StreamBuilder(
    //         stream: audioUrlsStream,
    //         builder: (context, audioSnapshot) {
    //           if (audioSnapshot.connectionState == ConnectionState.waiting) {
    //             return const Center(
    //               child: CircularProgressIndicator(color: Colors.white,),
    //             );
    //           } else if (audioSnapshot.hasError) {
    //             return Text('Error: ${audioSnapshot.error}');
    //           } else {
    //             return Scaffold(
    //               backgroundColor: Colors.transparent,
    //               appBar: AppBar(
    //                actions: [
    //                    IconButton(
    //                      onPressed: () {
    //                        Navigator.pushNamed(context,"/personalizePage");
    //                      },
    //                      icon: const Padding(
    //                        padding: EdgeInsets.all(20.0),
    //                        child: Icon(Icons.add),
    //                      ),
    //                      color: Colors.white,
    //                      iconSize: 30,
    //
    //                    )
    //                ],
    //                 backgroundColor: Colors.black,
    //                 foregroundColor: Colors.white,
    //                 shadowColor: const Color(0x80FFFFFF),
    //                 elevation: 0,
    //               ),
    //               body: ItemsListScreen(
    //                 ImagesPath: imagesSnapshot.data?? [],
    //                 onPressResponses: audioSnapshot.data?? [],
    //               ),
    //             );
    //           }
    //         },
    //       );
    //     }
    //   },
    // );
  }
}
