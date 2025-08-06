import 'package:flutter/material.dart';

import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WSweetsScreen extends StatelessWidget {
  const WSweetsScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: WCicularTwoScreen(
          centerRightImagePath: "assets/Images/Food/Sweets/sweets_yogurt.png",
          centerLeftImagePath: "assets/Images/Food/Sweets/sweets_macaroon.png",
          items: ImagesStrings().sweets_Screen,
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
