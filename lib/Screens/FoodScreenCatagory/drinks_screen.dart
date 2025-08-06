import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';

class DrinksScreen extends StatelessWidget {
  const DrinksScreen({super.key});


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
          centerRightImagePath: "assets/Images/Food/Drinks/ic_wine.jpeg",
          centerLeftItemLeft: 0,
          centerLeftItemtop: 45,
          centerLeftImagePath: "assets/Images/Food/Drinks/ic_tea_cup.png",
          listItemsleft: 38,
          listItemsTop: 40,
          items: ImagesStrings().drinks_Screen,
          radius: 130,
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
