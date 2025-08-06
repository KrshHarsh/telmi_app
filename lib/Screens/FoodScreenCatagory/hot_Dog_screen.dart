import 'package:flutter/material.dart';
import 'package:tellme/Customs/items_list-Screen.dart';
import '../../Utils/Constants/MyColors.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../Utils/Constants/localizationsLists.dart';

class HotDogScreen extends StatelessWidget {
  const HotDogScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
        backgroundColor: Colors.transparent,
        body: ItemsListScreen(
          ImagesPath: ImagesStrings().second_Hot_Dog_Screen,
          onPressResponses: Localizationslists(context).second_Hot_Dog_Screen(),
        )
    );
  }
}
