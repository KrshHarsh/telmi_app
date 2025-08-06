import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('it'),
    Locale('ru'),
    Locale('zh')
  ];

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @intro_Voice.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/english_intro.mp3'**
  String get intro_Voice;

  /// No description provided for @cleaning_wipe_away.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/wipe-away.mp3'**
  String get cleaning_wipe_away;

  /// No description provided for @brush_and_dustpan.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/1-brush and dustpan .mp3'**
  String get brush_and_dustpan;

  /// No description provided for @clean_the_floor.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/2-clean the floor.mp3'**
  String get clean_the_floor;

  /// No description provided for @clean_up_after_pet.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/3-clean upafter the pet.mp3'**
  String get clean_up_after_pet;

  /// No description provided for @hang_clothes.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/4-hang clothes.mp3'**
  String get hang_clothes;

  /// No description provided for @laundry_detergent.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/5-laundry detergent.mp3'**
  String get laundry_detergent;

  /// No description provided for @washing_machine.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/6-washing machine.mp3'**
  String get washing_machine;

  /// No description provided for @robot_vacuum_cleaner.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/8-robot vacuum cleaner.mp3'**
  String get robot_vacuum_cleaner;

  /// No description provided for @wash_dishes.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/9-wash dishes.mp3'**
  String get wash_dishes;

  /// No description provided for @vacuum_cleaner.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Cleaning/English/7-vacuum cleaner.mp3'**
  String get vacuum_cleaner;

  /// No description provided for @medicine_abdominal_pain.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/3_stomach ache.mp3'**
  String get medicine_abdominal_pain;

  /// No description provided for @medicine_medical_bed.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/4_stay in hospital.mp3'**
  String get medicine_medical_bed;

  /// No description provided for @medicine_doctor.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/5_doctor.mp3'**
  String get medicine_doctor;

  /// No description provided for @medicine_medical_examination.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/6_medical examination.mp3'**
  String get medicine_medical_examination;

  /// No description provided for @medicine_medical_record.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/7_doctor\'s report.mp3'**
  String get medicine_medical_record;

  /// No description provided for @medicine_medicines.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/8_medicines.mp3'**
  String get medicine_medicines;

  /// No description provided for @medicine_pregnant.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/1_body diagnostics.mp3'**
  String get medicine_pregnant;

  /// No description provided for @medicine_sick.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/2_high temperature.mp3'**
  String get medicine_sick;

  /// No description provided for @medicine_syringe.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/10_body ache.mp3'**
  String get medicine_syringe;

  /// No description provided for @medicine_sore_throat.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Medicines/English/9_sore throat.mp3'**
  String get medicine_sore_throat;

  /// No description provided for @machines_barbecue.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/1_Barbecue.mp3'**
  String get machines_barbecue;

  /// No description provided for @machines_blender.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/2_Blender.mp3'**
  String get machines_blender;

  /// No description provided for @machines_coffee_machine.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/3_Coffee machine.mp3'**
  String get machines_coffee_machine;

  /// No description provided for @machines_electric_kettle.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/4_Electric kettle.mp3'**
  String get machines_electric_kettle;

  /// No description provided for @machines_fireplace.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/5_Fireplace.mp3'**
  String get machines_fireplace;

  /// No description provided for @machines_hob.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/6_Hob.mp3'**
  String get machines_hob;

  /// No description provided for @machines_ipad.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/7_tablet.mp3'**
  String get machines_ipad;

  /// No description provided for @machines_laptop.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/8_Laptop.mp3'**
  String get machines_laptop;

  /// No description provided for @machines_measure.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/9_thermometer.mp3'**
  String get machines_measure;

  /// No description provided for @machines_microwave_oven.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/10_Microwave oven.mp3'**
  String get machines_microwave_oven;

  /// No description provided for @machines_mixer.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/11_Mixer.mp3'**
  String get machines_mixer;

  /// No description provided for @machines_pan.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/12_pan.mp3'**
  String get machines_pan;

  /// No description provided for @machines_phone.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/13_Phone.mp3'**
  String get machines_phone;

  /// No description provided for @machines_printer.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/14_Printer.mp3'**
  String get machines_printer;

  /// No description provided for @machines_wifi_router.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/20_Wifi router.mp3'**
  String get machines_wifi_router;

  /// No description provided for @machines_smart_tv.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/17_smart TV.mp3'**
  String get machines_smart_tv;

  /// No description provided for @machines_saucepan.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/16_Saucepan.mp3'**
  String get machines_saucepan;

  /// No description provided for @machines_refrigerator.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/15_Refrigerator.mp3'**
  String get machines_refrigerator;

  /// No description provided for @machines_smartwatch.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/18_Smart watch.mp3'**
  String get machines_smartwatch;

  /// No description provided for @machines_wahsing_machine.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Machines/English/19_Washing machine.mp3'**
  String get machines_wahsing_machine;

  /// No description provided for @city_bank.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/18_bank.mp3'**
  String get city_bank;

  /// No description provided for @city_car_wash.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/17_car wash.mp3'**
  String get city_car_wash;

  /// No description provided for @city_debit_card.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/16_bank card.mp3'**
  String get city_debit_card;

  /// No description provided for @city_elevator.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/15_elevator.mp3'**
  String get city_elevator;

  /// No description provided for @city_fire_department.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/14_fire department.mp3'**
  String get city_fire_department;

  /// No description provided for @city_garage.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/13_garage.mp3'**
  String get city_garage;

  /// No description provided for @city_gas_station.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/12_gas station.mp3'**
  String get city_gas_station;

  /// No description provided for @city_hospital.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/11_hospital.mp3'**
  String get city_hospital;

  /// No description provided for @city_house.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/10_house.mp3'**
  String get city_house;

  /// No description provided for @city_parking.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/20_parking.mp3'**
  String get city_parking;

  /// No description provided for @city_passport.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/9_passport.mp3'**
  String get city_passport;

  /// No description provided for @city_playground.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/19_playground.mp3'**
  String get city_playground;

  /// No description provided for @city_recycling_bin.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/8_recycle bin.mp3'**
  String get city_recycling_bin;

  /// No description provided for @city_repair_station.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/7_repair.mp3'**
  String get city_repair_station;

  /// No description provided for @city_restaurant.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/6_cafe.mp3'**
  String get city_restaurant;

  /// No description provided for @city_school.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/5_school.mp3'**
  String get city_school;

  /// No description provided for @city_shopping_cart.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/4_shopping cart.mp3'**
  String get city_shopping_cart;

  /// No description provided for @city_shopping_mall.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/3_shoppinng mall.mp3'**
  String get city_shopping_mall;

  /// No description provided for @city_stairs.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/2_stairs.mp3'**
  String get city_stairs;

  /// No description provided for @city_streets.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/City/English/1_streets.mp3'**
  String get city_streets;

  /// No description provided for @police_car.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/8_Police car.mp3'**
  String get police_car;

  /// No description provided for @taxi.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/13_Taxi.mp3'**
  String get taxi;

  /// No description provided for @airplane.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/1_Airplane.mp3'**
  String get airplane;

  /// No description provided for @ambulance.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/2_Ambulance.mp3'**
  String get ambulance;

  /// No description provided for @bus.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/3_Bus.mp3'**
  String get bus;

  /// No description provided for @car.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/4_Car.mp3'**
  String get car;

  /// No description provided for @truck.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/19_truck.mp3'**
  String get truck;

  /// No description provided for @firetruck.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/5_Fire truck.mp3'**
  String get firetruck;

  /// No description provided for @transport_garbage_truck.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/16_garbage truck.mp3'**
  String get transport_garbage_truck;

  /// No description provided for @helicopter.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/6_Helicopter.mp3'**
  String get helicopter;

  /// No description provided for @scooter.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/10_Scooter.mp3'**
  String get scooter;

  /// No description provided for @motorbike.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/7_Motorbike.mp3'**
  String get motorbike;

  /// No description provided for @road_bike.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/9_Road bike.mp3'**
  String get road_bike;

  /// No description provided for @transport_route_map.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/17_route map.mp3'**
  String get transport_route_map;

  /// No description provided for @snowmobile.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/11_snow mobile.mp3'**
  String get snowmobile;

  /// No description provided for @steamboat.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/12_Steam boat.mp3'**
  String get steamboat;

  /// No description provided for @tractor.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/14_Tractor.mp3'**
  String get tractor;

  /// No description provided for @tramway.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/15_Tramway.mp3'**
  String get tramway;

  /// No description provided for @transport_train.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/18_train.mp3'**
  String get transport_train;

  /// No description provided for @yacht.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Transport/English/20_yatch.mp3'**
  String get yacht;

  /// No description provided for @clothes_1.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/1_Backpack.mp3'**
  String get clothes_1;

  /// No description provided for @clothes_2.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/2_cap.mp3'**
  String get clothes_2;

  /// No description provided for @clothes_3.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/english_shirt.mp3'**
  String get clothes_3;

  /// No description provided for @clothes_4.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/4_flip-flops.mp3'**
  String get clothes_4;

  /// No description provided for @clothes_5.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/5_sandals.mp3'**
  String get clothes_5;

  /// No description provided for @clothes_6.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/6_boots.mp3'**
  String get clothes_6;

  /// No description provided for @clothes_7.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/7_hoodies.mp3'**
  String get clothes_7;

  /// No description provided for @clothes_8.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/8_pants.mp3'**
  String get clothes_8;

  /// No description provided for @clothes_9.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/9_shorts.mp3'**
  String get clothes_9;

  /// No description provided for @clothes_10.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/10_trousers.mp3'**
  String get clothes_10;

  /// No description provided for @clothes_11.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/11_socks.mp3'**
  String get clothes_11;

  /// No description provided for @clothes_12.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/12_sports shoe.mp3'**
  String get clothes_12;

  /// No description provided for @clothes_13.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/13_sports wear.mp3'**
  String get clothes_13;

  /// No description provided for @clothes_14.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/14_sunglasses.mp3'**
  String get clothes_14;

  /// No description provided for @clothes_15.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/15_sweater.mp3'**
  String get clothes_15;

  /// No description provided for @clothes_16.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/16_T-shirt.mp3'**
  String get clothes_16;

  /// No description provided for @clothes_17.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/17_scarf.mp3'**
  String get clothes_17;

  /// No description provided for @clothes_18.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/18_briefs.mp3'**
  String get clothes_18;

  /// No description provided for @clothes_19.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/19_winter jacket.mp3'**
  String get clothes_19;

  /// No description provided for @clothes_20.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Clothes/English/20_wool hat.mp3'**
  String get clothes_20;

  /// No description provided for @food_1.
  ///
  /// In en, this message translates to:
  /// **''**
  String get food_1;

  /// No description provided for @food_2.
  ///
  /// In en, this message translates to:
  /// **''**
  String get food_2;

  /// No description provided for @food_3.
  ///
  /// In en, this message translates to:
  /// **''**
  String get food_3;

  /// No description provided for @food_4.
  ///
  /// In en, this message translates to:
  /// **''**
  String get food_4;

  /// No description provided for @food_5.
  ///
  /// In en, this message translates to:
  /// **''**
  String get food_5;

  /// No description provided for @food_burger.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/English/1_burger.mp3'**
  String get food_burger;

  /// No description provided for @food_french_fries.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/English/2_french fries.mp3'**
  String get food_french_fries;

  /// No description provided for @food_8.
  ///
  /// In en, this message translates to:
  /// **''**
  String get food_8;

  /// No description provided for @pizza.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/English/4_pizza.mp3'**
  String get pizza;

  /// No description provided for @hot_dog.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/English/3_hot dogs.mp3'**
  String get hot_dog;

  /// No description provided for @hygene_1.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/1_take a bath.mp3'**
  String get hygene_1;

  /// No description provided for @hygene_2.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/2_brush your teeth.mp3'**
  String get hygene_2;

  /// No description provided for @hygene_3.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/3_comb your hair.mp3'**
  String get hygene_3;

  /// No description provided for @hygene_4.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/4_wash your face.mp3'**
  String get hygene_4;

  /// No description provided for @hygene_5.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/5_dry your hair.mp3'**
  String get hygene_5;

  /// No description provided for @hygene_6.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/6_wash your hands.mp3'**
  String get hygene_6;

  /// No description provided for @hygene_7.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/7_wash your hair.mp3'**
  String get hygene_7;

  /// No description provided for @hygene_8.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/8_Take soap.mp3'**
  String get hygene_8;

  /// No description provided for @hygene_9.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/9_cut your nails.mp3'**
  String get hygene_9;

  /// No description provided for @hygene_10.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/10_cut your hair.mp3'**
  String get hygene_10;

  /// No description provided for @hygene_11.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/11_take shampoo.mp3'**
  String get hygene_11;

  /// No description provided for @hygene_12.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/12_take a shower.mp3'**
  String get hygene_12;

  /// No description provided for @hygene_13.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/13_massage your face.mp3'**
  String get hygene_13;

  /// No description provided for @hygene_14.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/14_take a sponge.mp3'**
  String get hygene_14;

  /// No description provided for @hygene_15.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/15_paper napkins.mp3'**
  String get hygene_15;

  /// No description provided for @hygene_16.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/16_toilet.mp3'**
  String get hygene_16;

  /// No description provided for @hygene_17.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/17_toilet paper.mp3'**
  String get hygene_17;

  /// No description provided for @hygene_18.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/18_towels.mp3'**
  String get hygene_18;

  /// No description provided for @hygene_19.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/19_wash your feet.mp3'**
  String get hygene_19;

  /// No description provided for @hygene_20.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Hygene/English/20_wet wipes.mp3'**
  String get hygene_20;

  /// No description provided for @emotions_afraid.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/1_Mom.mp3'**
  String get emotions_afraid;

  /// No description provided for @emotions_angry.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/2_dad.mp3'**
  String get emotions_angry;

  /// No description provided for @emotions_anxious.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/3_teacher.mp3'**
  String get emotions_anxious;

  /// No description provided for @emotions_ashamed.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/4_I\'m happy.mp3'**
  String get emotions_ashamed;

  /// No description provided for @emotions_contempt.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/5_I\'m sad.mp3'**
  String get emotions_contempt;

  /// No description provided for @emotions_disgusted.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/6_I want to play.mp3'**
  String get emotions_disgusted;

  /// No description provided for @emotions_guilty.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/7_I\'m angry.mp3'**
  String get emotions_guilty;

  /// No description provided for @emotions_joyful.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/8_I want to study.mp3'**
  String get emotions_joyful;

  /// No description provided for @emotions_sad.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/9_don\'t touch.mp3'**
  String get emotions_sad;

  /// No description provided for @emotions_surprised.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Emotions/English/10_I want to sleep.mp3'**
  String get emotions_surprised;

  /// No description provided for @beer.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/3_smoothie.mp3'**
  String get beer;

  /// No description provided for @cocktails.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/4_cocktail.mp3'**
  String get cocktails;

  /// No description provided for @cocoa.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/5_cocoa.mp3'**
  String get cocoa;

  /// No description provided for @coffee.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/6_coffee.mp3'**
  String get coffee;

  /// No description provided for @cola.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/7_cola.mp3'**
  String get cola;

  /// No description provided for @milk.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/8_milk.mp3'**
  String get milk;

  /// No description provided for @water.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/water_english.mp3'**
  String get water;

  /// No description provided for @orange_juice.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/2_orange juice.mp3'**
  String get orange_juice;

  /// No description provided for @tea.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/10_tea.mp3'**
  String get tea;

  /// No description provided for @wine.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Drinks/English/9_drinking  yogurt.mp3'**
  String get wine;

  /// No description provided for @apricot.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/141_apricot.mp3'**
  String get apricot;

  /// No description provided for @coconut.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/142_coconut.mp3'**
  String get coconut;

  /// No description provided for @apple.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/6_green apple.mp3'**
  String get apple;

  /// No description provided for @green_apple.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/6_green apple.mp3'**
  String get green_apple;

  /// No description provided for @banana.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/4_banana.mp3'**
  String get banana;

  /// No description provided for @cherry.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/5_cherry.mp3'**
  String get cherry;

  /// No description provided for @kiwi.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/7_kiwi.mp3'**
  String get kiwi;

  /// No description provided for @lemon.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/8_lemon.mp3'**
  String get lemon;

  /// No description provided for @lime.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/9_lime.mp3'**
  String get lime;

  /// No description provided for @melon.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/10_melon.mp3'**
  String get melon;

  /// No description provided for @orange.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/11_orange.mp3'**
  String get orange;

  /// No description provided for @papaya.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/12_papaya.mp3'**
  String get papaya;

  /// No description provided for @pear.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/13_pear.mp3'**
  String get pear;

  /// No description provided for @pineapple.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/14_pineapple.mp3'**
  String get pineapple;

  /// No description provided for @pomegranate.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/16_pomegranate.mp3'**
  String get pomegranate;

  /// No description provided for @plum.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/15_plum.mp3'**
  String get plum;

  /// No description provided for @raspberry.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/17_raspberry.mp3'**
  String get raspberry;

  /// No description provided for @red_apple.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/18_red apple.mp3'**
  String get red_apple;

  /// No description provided for @strawberry.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/19_strawberry.mp3'**
  String get strawberry;

  /// No description provided for @watermelon.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/20_watermelon.mp3'**
  String get watermelon;

  /// No description provided for @peach.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Fruits/English/143_peach.mp3'**
  String get peach;

  /// No description provided for @soup_abondigas_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/3_meatball soup.mp3'**
  String get soup_abondigas_soup;

  /// No description provided for @soup_chicken_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/4_chicken soup.mp3'**
  String get soup_chicken_soup;

  /// No description provided for @soup_fish_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/5_fish soup.mp3'**
  String get soup_fish_soup;

  /// No description provided for @soup_mushroom_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/6_mushroom soup.mp3'**
  String get soup_mushroom_soup;

  /// No description provided for @soup_noodles.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/7_noodles.mp3'**
  String get soup_noodles;

  /// No description provided for @soup_pea_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/8_pea soup.mp3'**
  String get soup_pea_soup;

  /// No description provided for @soup_puree_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/1_cream soup.mp3'**
  String get soup_puree_soup;

  /// No description provided for @soup_bean_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/2_bean soup.mp3'**
  String get soup_bean_soup;

  /// No description provided for @soup_sour_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/10_pasta soup.mp3'**
  String get soup_sour_soup;

  /// No description provided for @soup_vegetable_soup.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Soup/English/9_vegetable soup.mp3'**
  String get soup_vegetable_soup;

  /// No description provided for @sweets_brownie.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/1_brownie.mp3'**
  String get sweets_brownie;

  /// No description provided for @sweets_candies.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/3_candies.mp3'**
  String get sweets_candies;

  /// No description provided for @sweets_cereals.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/4_cereals.mp3'**
  String get sweets_cereals;

  /// No description provided for @sweets_cake.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/2_cake.mp3'**
  String get sweets_cake;

  /// No description provided for @sweets_cookies.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/5_cookies.mp3'**
  String get sweets_cookies;

  /// No description provided for @sweets_donut.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/6_donut.mp3'**
  String get sweets_donut;

  /// No description provided for @sweets_ice_cream.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/7_ice cream.mp3'**
  String get sweets_ice_cream;

  /// No description provided for @sweets_lollipops.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/8_lollipop.mp3'**
  String get sweets_lollipops;

  /// No description provided for @sweets_macaroon.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/9_macaroon.mp3'**
  String get sweets_macaroon;

  /// No description provided for @sweets_yogurt.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Sweets/English/10_yougurt.mp3'**
  String get sweets_yogurt;

  /// No description provided for @vegetables_avocado.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/1_avacado.mp3'**
  String get vegetables_avocado;

  /// No description provided for @vegetables_bell_pepper.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/3_bell pepper.mp3'**
  String get vegetables_bell_pepper;

  /// No description provided for @vegetables_broccoli.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/4_broccoli.mp3'**
  String get vegetables_broccoli;

  /// No description provided for @vegetables_cabbage.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/5_cabbage.mp3'**
  String get vegetables_cabbage;

  /// No description provided for @vegetables_carrot.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/6_carrot.mp3'**
  String get vegetables_carrot;

  /// No description provided for @vegetables_chili_pepper.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/8_chilli pepper.mp3'**
  String get vegetables_chili_pepper;

  /// No description provided for @vegetables_courgette.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/10_courgette.mp3'**
  String get vegetables_courgette;

  /// No description provided for @vegetables_cucumber.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/11_cucumber.mp3'**
  String get vegetables_cucumber;

  /// No description provided for @vegetables_eggplant.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/12_eggplant.mp3'**
  String get vegetables_eggplant;

  /// No description provided for @vegetables_garlic.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/13_garlic.mp3'**
  String get vegetables_garlic;

  /// No description provided for @vegetables_onion.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/14_onion.mp3'**
  String get vegetables_onion;

  /// No description provided for @vegetables_potato.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/17_potato.mp3'**
  String get vegetables_potato;

  /// No description provided for @vegetables_pumpkin.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/18_pumpkin.mp3'**
  String get vegetables_pumpkin;

  /// No description provided for @vegetables_salad.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/19_salad.mp3'**
  String get vegetables_salad;

  /// No description provided for @vegetables_tomato.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/20_tomato.mp3'**
  String get vegetables_tomato;

  /// No description provided for @vegetables_beetroot.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/2_beetroot.mp3'**
  String get vegetables_beetroot;

  /// No description provided for @vegetables_cauliflower.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/7_cauliflower.mp3'**
  String get vegetables_cauliflower;

  /// No description provided for @vegetables_corn.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/9_corn.mp3'**
  String get vegetables_corn;

  /// No description provided for @vegetables_parsley.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/15_parsley.mp3'**
  String get vegetables_parsley;

  /// No description provided for @vegetables_peas.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Vegetables/English/16_peas.mp3'**
  String get vegetables_peas;

  /// No description provided for @second_course_barbecue.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/1_barbecue.mp3'**
  String get second_course_barbecue;

  /// No description provided for @second_course_cheese.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/2_cheese.mp3'**
  String get second_course_cheese;

  /// No description provided for @second_course_chicken.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/3_chicken.mp3'**
  String get second_course_chicken;

  /// No description provided for @second_course_chorizo.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/4_chorizo.mp3'**
  String get second_course_chorizo;

  /// No description provided for @second_course_cutlets.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/5_cutlets.mp3'**
  String get second_course_cutlets;

  /// No description provided for @second_course_egg.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/6_egg.mp3'**
  String get second_course_egg;

  /// No description provided for @second_course_english_breakfast.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/7_english breakfast.mp3'**
  String get second_course_english_breakfast;

  /// No description provided for @second_course_fish.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/8_fish.mp3'**
  String get second_course_fish;

  /// No description provided for @second_course_fish_steak.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/9_fish steak.mp3'**
  String get second_course_fish_steak;

  /// No description provided for @second_course_fried_potatoes.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/10_fried potatoes.mp3'**
  String get second_course_fried_potatoes;

  /// No description provided for @second_course_kebab.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/11_kebab.mp3'**
  String get second_course_kebab;

  /// No description provided for @second_course_meat_steak.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/12_meat steak.mp3'**
  String get second_course_meat_steak;

  /// No description provided for @second_course_paella.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/13_paella.mp3'**
  String get second_course_paella;

  /// No description provided for @second_course_pasta.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/14_pasta.mp3'**
  String get second_course_pasta;

  /// No description provided for @second_course_porridge.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/15_porridge.mp3'**
  String get second_course_porridge;

  /// No description provided for @second_course_rice.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/16_rice.mp3'**
  String get second_course_rice;

  /// No description provided for @second_course_salad.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/17_salad.mp3'**
  String get second_course_salad;

  /// No description provided for @second_course_sausage.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/18_sausage.mp3'**
  String get second_course_sausage;

  /// No description provided for @second_course_sushi.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/19_sushi.mp3'**
  String get second_course_sushi;

  /// No description provided for @second_course_vegetables.
  ///
  /// In en, this message translates to:
  /// **'assets/Audios/Food/Hot Dog/English/20_vegetables.mp3'**
  String get second_course_vegetables;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'hi',
        'it',
        'ru',
        'zh'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'it':
      return AppLocalizationsIt();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
