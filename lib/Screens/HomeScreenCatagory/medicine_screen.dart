import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';

class MedicineScreen extends StatelessWidget {
  const MedicineScreen({super.key});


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
          centerRightImagePath: "assets/Images/Medicines/medicine_sore_thoat.png",
          centerLeftItemLeft: 0,
          centerLeftItemtop: 45,
          centerLeftImagePath: "assets/Images/Medicines/medicine_syringe.png",
          listItemsleft: 38,
          listItemsTop: 40,
          items: ImagesStrings().medicine_Screen,
          radius: 130,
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
