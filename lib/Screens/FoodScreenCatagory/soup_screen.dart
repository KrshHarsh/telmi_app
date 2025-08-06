import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';

class SoupScreen extends StatelessWidget {
  const SoupScreen({super.key});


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
          centerRightImagePath: "assets/Images/Food/Soup/soup_vegetable_soup.png",
          centerLeftItemLeft: 0,
          centerLeftItemtop: 45,
          centerLeftImagePath: "assets/Images/Food/Soup/soup_sour_soup.png",
          listItemsleft: 38,
          listItemsTop: 40,
          items: ImagesStrings().soup_Screen,
          radius: 130,
          centeredRightItemNavigation: "",
          centeredLeftItemNavigation: "",
          routsList: [],
          onPressResponses: Localizationslists(context).soup_Screen(),
          onPressResponsesCenterLeft: Localizationslists(context).soup_sour_soup(),
          onPressResponsesCenterRight: Localizationslists(context).soup_vegetable_soup(),
        ),
    );
  }
}
