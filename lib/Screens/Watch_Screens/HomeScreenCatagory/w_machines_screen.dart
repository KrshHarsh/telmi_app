import 'package:flutter/material.dart';

import '../../../Customs/w_items_list-Screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WMachinesScreen extends StatelessWidget {
  const WMachinesScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: WItemsListScreen(
          ImagesPath: ImagesStrings().machines_Screen,
          onPressResponses: Localizationslists(context).machines_Screen(),
        )
    );
  }
}
