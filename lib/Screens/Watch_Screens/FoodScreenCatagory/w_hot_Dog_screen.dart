import 'package:flutter/material.dart';
import 'package:tellme/Customs/w_items_list-Screen.dart';

import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WHotDogScreen extends StatelessWidget {
  const WHotDogScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: WItemsListScreen(
          ImagesPath: ImagesStrings().second_Hot_Dog_Screen,
          onPressResponses: Localizationslists(context).second_Hot_Dog_Screen(),
        )
    );
  }
}
