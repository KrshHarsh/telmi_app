import 'package:flutter/material.dart';
import 'package:tellme/Utils/Constants/localizationsLists.dart';
import '../../Customs/circular_two_screen.dart';
import '../../Utils/Constants/images_string_list.dart';
import '../../l10n/app_localizations.dart';

class CleaningScreen extends StatelessWidget {
  const CleaningScreen({super.key});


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
        centerRightImagePath: "assets/Images/Cleaning/cleaning_wipe_away.png",
        centerLeftItemLeft: 0,
        centerLeftItemtop: 45,
        centerLeftImagePath: "assets/Images/Cleaning/cleaning_washing_machine.png",
        listItemsleft: 38,
        listItemsTop: 40,
        items: ImagesStrings().cleaning_Screen,
        radius: 130,
        centeredRightItemNavigation: "",
        centeredLeftItemNavigation: "",
        routsList: [],
        onPressResponses: Localizationslists(context).cleaning_Screen(),
        onPressResponsesCenterLeft: AppLocalizations.of(context)!.washing_machine,
        onPressResponsesCenterRight: AppLocalizations.of(context)!.cleaning_wipe_away,
      ),
    );
  }
}
