import 'package:flutter/material.dart';

import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';

class WMedicineScreen extends StatelessWidget {
  const WMedicineScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: WCicularTwoScreen(
          centerRightImagePath: "assets/Images/Medicines/medicine_sore_thoat.png",
          centerLeftImagePath: "assets/Images/Medicines/medicine_syringe.png",
          items: ImagesStrings().medicine_Screen,
          centeredRightItemNavigation: "",
          centeredLeftItemNavigation: "",
          routsList: [],
          onPressResponses: Localizationslists(context).medicines_Screen(),
          onPressResponsesCenterLeft: Localizationslists(context).medicine_syringe(),
          onPressResponsesCenterRight: Localizationslists(context).medicine_sore_throat(),
        ),
    );
  }
}
