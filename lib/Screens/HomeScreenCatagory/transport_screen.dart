import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Customs/items_list-Screen.dart';
import '../../Utils/Constants/MyColors.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../Utils/Constants/page_Routs.dart';

class TransportScreen extends StatelessWidget {
  const TransportScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.white,
        ),
        backgroundColor: Colors.transparent,
        body: ItemsListScreen(
          ImagesPath: ImagesStrings().transport_Screen,
          onPressResponses: Localizationslists(context).transport_Screen(),
        )
    );
  }
}