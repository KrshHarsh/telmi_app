import 'package:flutter/material.dart';

import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WEmotionsScreen extends StatelessWidget {
  const WEmotionsScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: WCicularTwoScreen(
        centerRightImagePath: "assets/Images/Emotions/emotions_surprised.png",
        centerLeftImagePath: "assets/Images/Emotions/emotions_sad.png",
        items: ImagesStrings().emotions_Screen,
        centeredRightItemNavigation: "",
        centeredLeftItemNavigation: "",
        routsList: [],
        onPressResponses: Localizationslists(context).emotions_Screen(),
        onPressResponsesCenterLeft:Localizationslists(context).emotions_sad(),
        onPressResponsesCenterRight: Localizationslists(context).emotions_surprised(),
      ),
    );
  }
}
