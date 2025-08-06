import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tellme/Controller/language_change_controller.dart';
import 'package:tellme/Screens/signIn_Screen.dart';
import 'package:tellme/Utils/responsive.dart';
import 'Screens/FoodScreenCatagory/drinks_screen.dart';
import 'Screens/FoodScreenCatagory/fruits_screen.dart';
import 'Screens/FoodScreenCatagory/hot_Dog_screen.dart';
import 'Screens/FoodScreenCatagory/soup_screen.dart';
import 'Screens/FoodScreenCatagory/sweets_screen.dart';
import 'Screens/FoodScreenCatagory/vegetables_screen.dart';
import 'Screens/HomeScreenCatagory/city_screen.dart';
import 'Screens/HomeScreenCatagory/cleaning_screen.dart';
import 'Screens/HomeScreenCatagory/clothes_screen.dart';
import 'Screens/HomeScreenCatagory/emotions_screen.dart';
import 'Screens/HomeScreenCatagory/food_screen.dart';
import 'Screens/HomeScreenCatagory/hygene_screen.dart';
import 'Screens/HomeScreenCatagory/machines_screen.dart';
import 'Screens/HomeScreenCatagory/medicine_screen.dart';
import 'Screens/HomeScreenCatagory/transport_screen.dart';
import 'Screens/Watch_Screens/FoodScreenCatagory/w_drinks_screen.dart';
import 'Screens/Watch_Screens/FoodScreenCatagory/w_fruits_screen.dart';
import 'Screens/Watch_Screens/FoodScreenCatagory/w_hot_Dog_screen.dart';
import 'Screens/Watch_Screens/FoodScreenCatagory/w_soup_screen.dart';
import 'Screens/Watch_Screens/FoodScreenCatagory/w_sweets_screen.dart';
import 'Screens/Watch_Screens/FoodScreenCatagory/w_vegetables_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_city_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_cleaning_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_clothes_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_emotions_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_food_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_hygene_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_machines_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_medicine_screen.dart';
import 'Screens/Watch_Screens/HomeScreenCatagory/w_transport_screen.dart';
import 'Screens/Watch_Screens/w_home_screen.dart';
import 'Screens/Watch_Screens/w_personalization_screen.dart';
import 'Screens/Watch_Screens/w_signIn_Screen.dart';
import 'Screens/Watch_Screens/w_signUp_Screen.dart';
import 'Screens/Watch_Screens/w_uploaded_data_show.dart';
import 'Screens/home_screen.dart';
import 'Screens/personalize_screen.dart';
import 'Screens/signUp_Screen.dart';
import 'Screens/uploaded_data_show.dart';
import 'Utils/Constants/page_Routs.dart';
import 'Utils/Constants/w_page_Routs.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform, name: "tel");

  SharedPreferences sp = await SharedPreferences.getInstance();
  final String languangeCode = sp.getString("language_code") ?? "";
  runApp(MyApp(localeCode: languangeCode));
}

class MyApp extends StatelessWidget {
  final String localeCode;

  MyApp({super.key, required this.localeCode});
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Widget build(BuildContext context) {
    Locale locale =
        localeCode.isEmpty ? const Locale('en') : Locale(localeCode);
    bool isWatch = ResponsiveClass(context).isWatch();

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => LanguageChangeController(),
        )
      ],
      child: Consumer<LanguageChangeController>(
        builder: (context, provider, child) {
          return MaterialApp(
            title: 'Hello',
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: provider.appLocale ?? locale,
            debugShowCheckedModeBanner: false,
            home: _auth.currentUser != null
                ? isWatch
                    ? const WHomePage()
                    : HomePage()
                : isWatch
                    ? const WSignupScreen()
                    : SignInScreen(),
            // home: const HomePage(),
            initialRoute: "/",
            routes: {
              MyRouts.homePage: (context) => HomePage(),
              MyRouts.personalize: (context) => const PersonalizeScreen(),
              MyRouts.SignupScreen: (context) => SignupScreen(),
              MyRouts.SignInScreen: (context) => SignInScreen(),
              MyRouts.machinesScreen: (context) => const MachinesScreen(),
              MyRouts.cleaningScreen: (context) => const CleaningScreen(),
              MyRouts.cityScreen: (context) => const CityScreen(),
              MyRouts.emotionsScreen: (context) => const EmotionsScreen(),
              MyRouts.transportScreen: (context) => const TransportScreen(),
              MyRouts.medicineScreen: (context) => const MedicineScreen(),
              MyRouts.foodScreen: (context) => const FoodScreen(),
              MyRouts.clothesScreen: (context) => const ClothesScreen(),
              MyRouts.hygeneScreen: (context) => const HygeneScreen(),
              MyRouts.sweetsScreen: (context) => const SweetsScreen(),
              MyRouts.drinksScreen: (context) => const DrinksScreen(),
              MyRouts.vegetablesScreen: (context) => const VegetablesScreen(),
              MyRouts.FruitsScreen: (context) => const FruitsScreen(),
              MyRouts.SoupScreen: (context) => const SoupScreen(),
              MyRouts.HotDogScreen: (context) => const HotDogScreen(),
              MyRouts.uploadedDataShow: (context) => const UploadedDataShow(),

              //For Watch
              WMyRouts.whomePage: (context) => const WHomePage(),
              WMyRouts.wpersonalization: (context) =>
                  const WPersonalizationScreen(),
              WMyRouts.wSignupScreen: (context) => const WSignupScreen(),
              WMyRouts.wSignInScreen: (context) => WSignInScreen(),
              WMyRouts.wmachinesScreen: (context) => const WMachinesScreen(),
              WMyRouts.wcleaningScreen: (context) => const WCleaningScreen(),
              WMyRouts.wcityScreen: (context) => const WCityScreen(),
              WMyRouts.wemotionsScreen: (context) => const WEmotionsScreen(),
              WMyRouts.wtransportScreen: (context) => const WTransportScreen(),
              WMyRouts.wmedicineScreen: (context) => const WMedicineScreen(),
              WMyRouts.wfoodScreen: (context) => const WFoodScreen(),
              WMyRouts.wclothesScreen: (context) => const WClothesScreen(),
              WMyRouts.whygeneScreen: (context) => const WHygeneScreen(),
// Food Screen Routs
              WMyRouts.wsweetsScreen: (context) => const WSweetsScreen(),
              WMyRouts.wdrinksScreen: (context) => const WDrinksScreen(),
              WMyRouts.wvegetablesScreen: (context) =>
                  const WVegetablesScreen(),
              WMyRouts.wFruitsScreen: (context) => const WFruitsScreen(),
              WMyRouts.wSoupScreen: (context) => const WSoupScreen(),
              WMyRouts.wHotDogScreen: (context) => const WHotDogScreen(),
              WMyRouts.wuploadedDataShow: (context) => const WUploadedDataShow()
            },
          );
        },
      ),
    );
  }
}
