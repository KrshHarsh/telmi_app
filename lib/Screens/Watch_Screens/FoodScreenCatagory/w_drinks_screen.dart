import 'package:flutter/material.dart';

import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WDrinksScreen extends StatelessWidget {
  const WDrinksScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: WCicularTwoScreen(
          centerRightImagePath: "assets/Images/Food/Drinks/ic_wine.jpeg",
          centerLeftImagePath: "assets/Images/Food/Drinks/ic_tea_cup.png",
          items: ImagesStrings().drinks_Screen,
          centeredRightItemNavigation: "",
          centeredLeftItemNavigation: "",
          routsList:[],
          onPressResponses: Localizationslists(context).drink_Screen(),
          onPressResponsesCenterLeft:     Localizationslists(context).tea(),
          onPressResponsesCenterRight:     Localizationslists(context).wine(),
        ),
    );
  }
}
