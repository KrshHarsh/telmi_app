import 'package:flutter/material.dart';

import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';
import '../../../Utils/Constants/w_page_Routs.dart';

class WFoodScreen extends StatelessWidget {
  const WFoodScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: WCicularTwoScreen(
        centerLeftImagePath: "assets/Images/Food/ic_hot_dog.png",
        centerRightImagePath: "assets/Images/Food/ic_baseline_pizza.png",
        items: ImagesStrings().food_Home_Screen,
        centeredRightItemNavigation: "",
        centeredLeftItemNavigation: "",
        routsList: WMyRoutsList().wroutsListScreenFood,
        onPressResponses: Localizationslists(context).food_home_Screen(),
        onPressResponsesCenterLeft: Localizationslists(context).pizza(),
        onPressResponsesCenterRight: Localizationslists(context).hot_dog(),
      ),
    );
  }
}
