import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';

class SweetsScreen extends StatelessWidget {
  const SweetsScreen({super.key});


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
          centerRightImagePath: "assets/Images/Food/Sweets/sweets_yogurt.png",
          centerLeftItemLeft: 0,
          centerLeftItemtop: 45,
          centerLeftImagePath: "assets/Images/Food/Sweets/sweets_macaroon.png",
          listItemsleft: 38,
          listItemsTop: 40,
          items: ImagesStrings().sweets_Screen,
          radius: 130,
          centeredRightItemNavigation: "",
          centeredLeftItemNavigation: "",
          routsList: [],
          onPressResponses: Localizationslists(context).sweets_Screen(),
          onPressResponsesCenterLeft: Localizationslists(context).sweets_macaroon(),
          onPressResponsesCenterRight: Localizationslists(context).sweets_yogurt(),
        ),
    );
  }
}
