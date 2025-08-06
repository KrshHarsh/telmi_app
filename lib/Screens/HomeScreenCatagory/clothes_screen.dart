import 'package:flutter/material.dart';
import '../../Customs/items_list-Screen.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../Utils/Constants/localizationsLists.dart';

class ClothesScreen extends StatelessWidget {
  const ClothesScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
      ),
      backgroundColor: Colors.transparent,
      body: ItemsListScreen(
        ImagesPath: ImagesStrings().clothes_Screen,
        onPressResponses: Localizationslists(context).clothes_Screen(),
      ),
    );
  }
}
