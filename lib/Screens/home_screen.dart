import 'dart:developer';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tellme/Controller/get_from_firebase.dart';
import 'package:tellme/Screens/manage_subscription.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import 'package:tellme/subscription.dart';
import '../Controller/language_change_controller.dart';
import '../Customs/circular_One_Screen.dart';
import '../Utils/Constants/images_string_list.dart';
import '../Utils/Constants/page_Routs.dart';
import '../Utils/audio_player.dart';
import '../l10n/app_localizations.dart';

enum Language {
  english,
  russian,
  italian,
  hindi,
  chines,
  french,
  german,
  spanish
}

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  GetFromFirebase getFromFirebase = GetFromFirebase();
  final User? user = FirebaseAuth.instance.currentUser;

  late final String userName;
  final bool isActive = false;
  Locale? _lastPlayedLocale;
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

  @override
  Widget build(BuildContext context) {
    log("Come here");
    final currentLocale = Localizations.localeOf(context);
    if (_lastPlayedLocale != currentLocale) {
      _lastPlayedLocale = currentLocale;
      log("Playing intro audio for locale: ${currentLocale.languageCode}");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final voicePath = Localizationslists(context).intro_Voice();
        log("Audio path to play: ${voicePath}");
        AudioPlayerClass().playAudio(context, voicePath);
      });
    }

    return StreamBuilder(
      stream: getFromFirebase.getUserFromFirestore(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          log("Data for the user is ${snapshot.data}");
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
              actions: [
                Consumer<LanguageChangeController>(
                  builder: (context, provider, child) {
                    return PopupMenuButton(
                      onSelected: (Language item) async {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            );
                          },
                        );

                        // Delay for 2 seconds
                        await Future.delayed(const Duration(seconds: 2));

                        // Close the CircularProgressIndicator after 2 seconds
                        Navigator.pop(context);

                        // Update the language based on the selection
                        if (Language.english.name == item.name) {
                          await provider.languageChange(const Locale("en"));
                        } else if (Language.russian.name == item.name) {
                          await provider.languageChange(const Locale("ru"));
                        } else if (Language.italian.name == item.name) {
                          await provider.languageChange(const Locale("it"));
                        } else if (Language.hindi.name == item.name) {
                          await provider.languageChange(const Locale("hi"));
                        } else if (Language.chines.name == item.name) {
                          await provider.languageChange(const Locale("zh"));
                        } else if (Language.french.name == item.name) {
                          await provider.languageChange(const Locale("fr"));
                        } else if (Language.german.name == item.name) {
                          await provider.languageChange(const Locale("de"));
                        } else if (Language.spanish.name == item.name) {
                          await provider.languageChange(const Locale("es"));
                        }
                        log("voice ${AppLocalizations.of(context)!.intro_Voice}");

                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          AudioPlayerClass().playAudio(context,
                              Localizationslists(context).intro_Voice());
                        });
                      },
                      color: Colors.black,
                      icon: const Icon(
                        Icons.language,
                        color: Colors.white,
                        size: 30,
                      ),
                      itemBuilder: (BuildContext context) =>
                          <PopupMenuEntry<Language>>[
                        const PopupMenuItem(
                          value: Language.english,
                          child: Text(
                            "English",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.russian,
                          child: Text(
                            "Russian",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.italian,
                          child: Text(
                            "Italian",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.hindi,
                          child: Text(
                            "Hindi",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.chines,
                          child: Text(
                            "Chines",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.french,
                          child: Text(
                            "French",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.german,
                          child: Text(
                            "German",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.spanish,
                          child: Text(
                            "Spanish",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  },
                ),
                IconButton(
                  onPressed: () async {
                    bool isPremium = await _isUserPremium();
                    if (isPremium) {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ManageSubscription(),
                          ));
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SubscriptionScreen(),
                        ),
                      );
                    }
                  },
                  icon:
                      const Icon(Icons.workspace_premium, color: Colors.white),
                ),
                IconButton(
                  onPressed: () async {
                    bool isSignOut = await FirebaseAuth.instance
                        .signOut()
                        .then(
                          (value) => true,
                        )
                        .catchError((Error) => false);
                    if (isSignOut) {
                      Navigator.pushReplacementNamed(context, "/SignupScreen");
                    } else {
                      print("Error in SignOut");
                    }
                  },
                  icon: const Icon(Icons.logout, color: Colors.white),
                ),
              ],
              title: Text(
                  overflow: TextOverflow.ellipsis,
                  "${AppLocalizations.of(context)!.hello}, ${snapshot.data!["Username"]}"),
              shadowColor: const Color(0x80FFFFFF),
            ),
            backgroundColor: Colors.transparent,
            body: CicularOneScreen(
              radius: 125,
              centerImagePath: "assets/Images/logo.png",
              centerItemLeft: 60,
              centerItemtop: 115,
              listItemsleft: 41,
              listItemsTop: 100,
              items: ImagesStrings().home_Screen,
              onPressResponses: MyRoutsList().home_Page_RoutsList,
              onPressResponsesCenter: "",
              routsList: MyRoutsList().home_Page_RoutsList,
            ),
          );
        } else {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: Colors.black,
              foregroundColor: Colors.white,
              elevation: 0,
              actions: [
                Consumer<LanguageChangeController>(
                  builder: (context, provider, child) {
                    return PopupMenuButton(
                      onSelected: (Language item) async {
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return const Center(
                              child: CircularProgressIndicator(
                                color: Colors.white,
                              ),
                            );
                          },
                        );

                        // Delay for 2 seconds
                        await Future.delayed(const Duration(seconds: 2));

                        // Close the CircularProgressIndicator after 2 seconds
                        Navigator.pop(context);

                        // Update the language based on the selection
                        if (Language.english.name == item.name) {
                          provider.languageChange(const Locale("en"));
                        } else if (Language.russian.name == item.name) {
                          provider.languageChange(const Locale("ru"));
                        } else if (Language.italian.name == item.name) {
                          provider.languageChange(const Locale("it"));
                        } else if (Language.hindi.name == item.name) {
                          provider.languageChange(const Locale("hi"));
                        } else if (Language.chines.name == item.name) {
                          provider.languageChange(const Locale("zh"));
                        } else if (Language.french.name == item.name) {
                          provider.languageChange(const Locale("fr"));
                        } else if (Language.german.name == item.name) {
                          provider.languageChange(const Locale("de"));
                        } else if (Language.spanish.name == item.name) {
                          provider.languageChange(const Locale("es"));
                        }
                      },
                      color: Colors.black,
                      icon: const Icon(
                        Icons.language,
                        color: Colors.white,
                        size: 30,
                      ),
                      itemBuilder: (BuildContext context) =>
                          <PopupMenuEntry<Language>>[
                        const PopupMenuItem(
                          value: Language.english,
                          child: Text(
                            "English",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.russian,
                          child: Text(
                            "Russian",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.italian,
                          child: Text(
                            "Italian",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.hindi,
                          child: Text(
                            "Hindi",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.chines,
                          child: Text(
                            "Chines",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.french,
                          child: Text(
                            "French",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.german,
                          child: Text(
                            "German",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        const PopupMenuItem(
                          value: Language.spanish,
                          child: Text(
                            "Spanish",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
              title: Text("${AppLocalizations.of(context)!.hello}, Unknown"),
              shadowColor: const Color(0x80FFFFFF),
            ),
            backgroundColor: Colors.transparent,
            body: CicularOneScreen(
              radius: 125,
              centerImagePath: "assets/Images/logo.png",
              centerItemLeft: 60,
              centerItemtop: 115,
              listItemsleft: 41,
              listItemsTop: 100,
              items: ImagesStrings().home_Screen,
              onPressResponses: MyRoutsList().home_Page_RoutsList,
              onPressResponsesCenter: "",
              routsList: MyRoutsList().home_Page_RoutsList,
            ),
          );
        }
      },
    );
  }
}
