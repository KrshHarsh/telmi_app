import 'package:flutter/material.dart';

import '../../Customs/w_circular_One_Screen.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../Utils/Constants/localizationsLists.dart';
import '../../Utils/Constants/w_page_Routs.dart';
import '../../Utils/audio_player.dart';

class WHomePage extends StatelessWidget {
  const WHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    AudioPlayerClass()
        .playAudio(context, Localizationslists(context).intro_Voice());
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: WCicularOneScreen(
        radius: MediaQuery.of(context).size.width * 0.35,
        centerImagePath: "assets/Images/logo.png",
        centerItemLeft: MediaQuery.of(context).size.width * 0.17,
        centerItemtop: MediaQuery.of(context).size.height * 0.16,
        listItemsleft: MediaQuery.of(context).size.width * 0.10,
        listItemsTop: MediaQuery.of(context).size.height * 0.12,
        items: ImagesStrings().home_Screen,
        onPressResponses: WMyRoutsList().whome_Page_RoutsList,
        onPressResponsesCenter: "",
        routsList: WMyRoutsList().whome_Page_RoutsList,
      ),
    );
  }
}
