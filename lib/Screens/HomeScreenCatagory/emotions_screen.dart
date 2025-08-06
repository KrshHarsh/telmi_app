import 'package:flutter/material.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../Utils/Constants/localizationsLists.dart';

class EmotionsScreen extends StatelessWidget {
  const EmotionsScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.transparent,
      body: CicularTwoScreen(
        centerRightItemLeft: 80,
        centerRightItemtop: 45,
        centerRightImagePath: "assets/Images/Emotions/emotions_surprised.png",
        centerLeftItemLeft: 0,
        centerLeftItemtop: 45,
        centerLeftImagePath: "assets/Images/Emotions/emotions_sad.png",
        listItemsleft: 38,
        listItemsTop: 40,
        items: ImagesStrings().emotions_Screen,
        radius: 130,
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
