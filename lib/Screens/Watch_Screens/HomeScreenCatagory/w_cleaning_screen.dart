import 'package:flutter/material.dart';
import '../../../Customs/w_circular_two_screen.dart';
import '../../../Utils/Constants/images_string_list.dart';
import '../../../Utils/Constants/localizationsLists.dart';
import '../../../l10n/app_localizations.dart';

class WCleaningScreen extends StatelessWidget {
  const WCleaningScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: WCicularTwoScreen(
        centerRightImagePath: "assets/Images/Cleaning/cleaning_wipe_away.png",
        centerLeftImagePath: "assets/Images/Cleaning/cleaning_washing_machine.png",
        items: ImagesStrings().cleaning_Screen,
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
