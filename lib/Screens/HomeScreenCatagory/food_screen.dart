import 'package:flutter/material.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../Utils/Constants/localizationsLists.dart';
import '../../Utils/Constants/page_Routs.dart';

class FoodScreen extends StatelessWidget {
  const FoodScreen({super.key});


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
        centerRightImagePath: "assets/Images/Food/ic_hot_dog.png",
        centerLeftItemLeft: 0,
        centerLeftItemtop: 45,
        centerLeftImagePath: "assets/Images/Food/ic_baseline_pizza.png",
        listItemsleft: 38,
        listItemsTop: 40,
        items: ImagesStrings().food_Home_Screen,
        radius: 130,
        centeredRightItemNavigation: "",
        centeredLeftItemNavigation: "",
        routsList: MyRoutsList().routsListScreenFood,
        onPressResponses: Localizationslists(context).food_home_Screen(),
        onPressResponsesCenterLeft: Localizationslists(context).pizza(),
        onPressResponsesCenterRight: Localizationslists(context).hot_dog(),
      ),
    );
  }
}
