import 'package:flutter/material.dart';

import '../../../Customs/w_items_list-Screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WCityScreen extends StatelessWidget {
  const WCityScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: WItemsListScreen(
          ImagesPath: ImagesStrings().city_Screen,
          onPressResponses: Localizationslists(context).city_Screen(),
        )
    );
  }
}
