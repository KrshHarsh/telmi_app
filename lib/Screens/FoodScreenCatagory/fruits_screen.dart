import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/items_list-Screen.dart';
import '../../Utils/Constants/images_string_list.dart';

class FruitsScreen extends StatelessWidget {
  const FruitsScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
        backgroundColor: Colors.transparent,
        body: ItemsListScreen(
          ImagesPath: ImagesStrings().fruits_Screen,
          onPressResponses: Localizationslists(context).fruits_Screen(),
        )
    );
  }
}
