import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tellme/Controller/get_from_firebase.dart';
import 'package:tellme/Screens/Watch_Screens/wSubscription.dart';

import '../../Controller/language_change_controller.dart';
import '../../Customs/w_items_list-Screen.dart';
import '../../subscription.dart';

enum Language { english, russian, italian, hindi, chines, french, german, spanish }
class WUploadedDataShow extends StatefulWidget {
  const WUploadedDataShow({super.key});

  @override
  State<WUploadedDataShow> createState() => _WUploadedDataShowState();
}

class _WUploadedDataShowState extends State<WUploadedDataShow> {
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
    return StreamBuilder(
      stream: imagesUrlsStream,
      builder: (context, imagesSnapshot) {
        if (imagesSnapshot.connectionState == ConnectionState.waiting) {
          return Center(
            child: CircularProgressIndicator(color: Colors.white,),
          );
        } else if (imagesSnapshot.hasError) {
          return Text('Error: ${imagesSnapshot.error}');
        } else {
          return StreamBuilder(
            stream: audioUrlsStream,
            builder: (context, audioSnapshot) {
              if (audioSnapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: CircularProgressIndicator(color: Colors.white,),
                );
              } else if (audioSnapshot.hasError) {
                return Text('Error: ${audioSnapshot.error}');
              } else {
                return Scaffold(
                  appBar: AppBar(
                    toolbarHeight: 35,
                    backgroundColor: Colors.black,
                    shadowColor: Colors.black,
                    elevation: 10,
                    centerTitle: true,
                    title: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          IconButton(onPressed: () {
                            // Navigator.pushNamed(context, "/wpersonalizationPage");
                            Navigator.push(context,MaterialPageRoute(builder: (context) => WSubScriptionScreen(),));
                          },
                          icon: Icon(Icons.add, color: Colors.white, size: 20,),),
                          Consumer<LanguageChangeController>(
                            builder: (context, provider, child) {
                              return PopupMenuButton(
                                onSelected: (Language item) {
                                  if (Language.english.name == item.name) {
                                    provider.languageChange(Locale("en"));
                                  } else if (Language.russian.name == item.name) {
                                    provider.languageChange(Locale("ru"));
                                  } else if (Language.italian.name == item.name) {
                                    provider.languageChange(Locale("it"));
                                  } else if (Language.hindi.name == item.name) {
                                    provider.languageChange(Locale("hi"));
                                  }else if (Language.chines.name == item.name) {
                                    provider.languageChange(Locale("zh"));
                                  }else if (Language.french.name == item.name) {
                                    provider.languageChange(Locale("fr"));
                                  }else if (Language.german.name == item.name) {
                                    provider.languageChange(Locale("de"));
                                  }else if (Language.spanish.name == item.name) {
                                    provider.languageChange(Locale("es"));
                                  }
                                },
                                color: Colors.black,

                                icon: Icon(
                                  Icons.language,
                                  color: Colors.white,
                                  size: 20,
                                ),

                                itemBuilder: (BuildContext context) =>
                                <PopupMenuEntry<Language>>[
                                  const PopupMenuItem(
                                      value: Language.english,
                                      child: Text(
                                        "English",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.russian,
                                      child: Text(
                                        "Russian",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.italian,
                                      child: Text(
                                        "Italian",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.hindi,
                                      child: Text(
                                        "Hindi",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.chines,
                                      child: Text(
                                        "Chines",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.french,
                                      child: Text(
                                        "French",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.german,
                                      child: Text(
                                        "German",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                  const PopupMenuItem(
                                      value: Language.spanish,
                                      child: Text(
                                        "Spanish",
                                        style: TextStyle(color: Colors.white),
                                      )),
                                ],
                              );
                            },
                          ),

                        ],
                      ),
                    ),
                  ),

                  backgroundColor: Colors.transparent,
                  body: WItemsListScreen(
                    ImagesPath: imagesSnapshot.data?? [], // Null check here
                    onPressResponses: audioSnapshot.data?? [], // Null check here
                  ),
                );
              }
            },
          );
        }
      },
    );

  }
}