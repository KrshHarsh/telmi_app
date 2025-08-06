import 'package:flutter/material.dart';

import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WSoupScreen extends StatelessWidget {
  const WSoupScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: WCicularTwoScreen(
          centerRightImagePath: "assets/Images/Food/Soup/soup_vegetable_soup.png",
          centerLeftImagePath: "assets/Images/Food/Soup/soup_sour_soup.png",
          items: ImagesStrings().soup_Screen,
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
