import 'package:flutter/cupertino.dart';

import '../../l10n/app_localizations.dart';

class Localizationslists {
  final BuildContext context;
  Localizationslists(this.context);

  String intro_Voice() {
    return AppLocalizations.of(context)!.intro_Voice;
  }

  String emotions_sad() {
    return AppLocalizations.of(context)!.emotions_sad;
  }

  String emotions_surprised() {
    return AppLocalizations.of(context)!.emotions_surprised;
  }

  String pizza() {
    return AppLocalizations.of(context)!.pizza;
  }

  String hot_dog() {
    return AppLocalizations.of(context)!.hot_dog;
  }

  String medicine_syringe() {
    return AppLocalizations.of(context)!.medicine_syringe;
  }

  String medicine_sore_throat() {
    return AppLocalizations.of(context)!.medicine_sore_throat;
  }

  String sweets_macaroon() {
    return AppLocalizations.of(context)!.sweets_macaroon;
  }

  String sweets_yogurt() {
    return AppLocalizations.of(context)!.sweets_yogurt;
  }

  String soup_sour_soup() {
    return AppLocalizations.of(context)!.soup_sour_soup;
  }

  String soup_vegetable_soup() {
    return AppLocalizations.of(context)!.soup_vegetable_soup;
  }

  String tea() {
    return AppLocalizations.of(context)!.tea;
  }

  String wine() {
    return AppLocalizations.of(context)!.wine;
  }

  List<String> cleaning_Screen() {
    return [
      AppLocalizations.of(context)!.brush_and_dustpan,
      AppLocalizations.of(context)!.clean_the_floor,
      AppLocalizations.of(context)!.clean_up_after_pet,
      AppLocalizations.of(context)!.hang_clothes,
      AppLocalizations.of(context)!.laundry_detergent,
      AppLocalizations.of(context)!.robot_vacuum_cleaner,
      AppLocalizations.of(context)!.vacuum_cleaner,
      AppLocalizations.of(context)!.wash_dishes,
    ];
  }

  List<String> drink_Screen() {
    return [
      AppLocalizations.of(context)!.beer,
      AppLocalizations.of(context)!.cocktails,
      AppLocalizations.of(context)!.cocoa,
      AppLocalizations.of(context)!.coffee,
      AppLocalizations.of(context)!.cola,
      AppLocalizations.of(context)!.milk,
      AppLocalizations.of(context)!.water,
      AppLocalizations.of(context)!.orange_juice
    ];
  }

  List<String> sweets_Screen() {
    return [
      AppLocalizations.of(context)!.sweets_brownie,
      AppLocalizations.of(context)!.sweets_candies,
      AppLocalizations.of(context)!.sweets_cereals,
      AppLocalizations.of(context)!.sweets_cake,
      AppLocalizations.of(context)!.sweets_cookies,
      AppLocalizations.of(context)!.sweets_donut,
      AppLocalizations.of(context)!.sweets_ice_cream,
      AppLocalizations.of(context)!.sweets_lollipops
    ];
  }

  List<String> soup_Screen() {
    return [
      AppLocalizations.of(context)!.soup_abondigas_soup,
      AppLocalizations.of(context)!.soup_chicken_soup,
      AppLocalizations.of(context)!.soup_fish_soup,
      AppLocalizations.of(context)!.soup_mushroom_soup,
      AppLocalizations.of(context)!.soup_noodles,
      AppLocalizations.of(context)!.soup_pea_soup,
      AppLocalizations.of(context)!.soup_puree_soup,
      AppLocalizations.of(context)!.soup_bean_soup
    ];
  }

  List<String> emotions_Screen() {
    return [
      AppLocalizations.of(context)!.emotions_afraid,
      AppLocalizations.of(context)!.emotions_angry,
      AppLocalizations.of(context)!.emotions_anxious,
      AppLocalizations.of(context)!.emotions_ashamed,
      AppLocalizations.of(context)!.emotions_contempt,
      AppLocalizations.of(context)!.emotions_disgusted,
      AppLocalizations.of(context)!.emotions_guilty,
      AppLocalizations.of(context)!.emotions_joyful,
    ];
  }

  List<String> food_home_Screen() {
    return [
      AppLocalizations.of(context)!.food_1,
      AppLocalizations.of(context)!.food_2,
      AppLocalizations.of(context)!.food_3,
      AppLocalizations.of(context)!.food_4,
      AppLocalizations.of(context)!.food_5,
      AppLocalizations.of(context)!.food_burger,
      AppLocalizations.of(context)!.food_french_fries,
      AppLocalizations.of(context)!.food_8,
    ];
  }

  List<String> medicines_Screen() {
    return [
      AppLocalizations.of(context)!.medicine_abdominal_pain,
      AppLocalizations.of(context)!.medicine_medical_bed,
      AppLocalizations.of(context)!.medicine_doctor,
      AppLocalizations.of(context)!.medicine_medical_examination,
      AppLocalizations.of(context)!.medicine_medical_record,
      AppLocalizations.of(context)!.medicine_medicines,
      AppLocalizations.of(context)!.medicine_pregnant,
      AppLocalizations.of(context)!.medicine_sick,
    ];
  }

  List<String> machines_Screen() {
    return [
      AppLocalizations.of(context)!.machines_barbecue,
      AppLocalizations.of(context)!.machines_blender,
      AppLocalizations.of(context)!.machines_coffee_machine,
      AppLocalizations.of(context)!.machines_electric_kettle,
      AppLocalizations.of(context)!.machines_fireplace,
      AppLocalizations.of(context)!.machines_hob,
      AppLocalizations.of(context)!.machines_ipad,
      AppLocalizations.of(context)!.machines_laptop,
      AppLocalizations.of(context)!.machines_measure,
      AppLocalizations.of(context)!.machines_microwave_oven,
      AppLocalizations.of(context)!.machines_mixer,
      AppLocalizations.of(context)!.machines_pan,
      AppLocalizations.of(context)!.machines_phone,
      AppLocalizations.of(context)!.machines_printer,
      AppLocalizations.of(context)!.machines_wifi_router,
      AppLocalizations.of(context)!.machines_smart_tv,
      AppLocalizations.of(context)!.machines_saucepan,
      AppLocalizations.of(context)!.machines_refrigerator,
      AppLocalizations.of(context)!.machines_smartwatch,
      AppLocalizations.of(context)!.machines_wahsing_machine,
    ];
  }

  List<String> city_Screen() {
    return [
      AppLocalizations.of(context)!.city_bank,
      AppLocalizations.of(context)!.city_car_wash,
      AppLocalizations.of(context)!.city_debit_card,
      AppLocalizations.of(context)!.city_elevator,
      AppLocalizations.of(context)!.city_fire_department,
      AppLocalizations.of(context)!.city_garage,
      AppLocalizations.of(context)!.city_gas_station,
      AppLocalizations.of(context)!.city_hospital,
      AppLocalizations.of(context)!.city_house,
      AppLocalizations.of(context)!.city_parking,
      AppLocalizations.of(context)!.city_passport,
      AppLocalizations.of(context)!.city_playground,
      AppLocalizations.of(context)!.city_recycling_bin,
      AppLocalizations.of(context)!.city_repair_station,
      AppLocalizations.of(context)!.city_restaurant,
      AppLocalizations.of(context)!.city_school,
      AppLocalizations.of(context)!.city_shopping_cart,
      AppLocalizations.of(context)!.city_shopping_mall,
      AppLocalizations.of(context)!.city_stairs,
      AppLocalizations.of(context)!.city_streets,
    ];
  }

  List<String> transport_Screen() {
    return [
      AppLocalizations.of(context)!.police_car,
      AppLocalizations.of(context)!.taxi,
      AppLocalizations.of(context)!.airplane,
      AppLocalizations.of(context)!.ambulance,
      AppLocalizations.of(context)!.bus,
      AppLocalizations.of(context)!.car,
      AppLocalizations.of(context)!.truck,
      AppLocalizations.of(context)!.firetruck,
      AppLocalizations.of(context)!.transport_garbage_truck,
      AppLocalizations.of(context)!.helicopter,
      AppLocalizations.of(context)!.scooter,
      AppLocalizations.of(context)!.motorbike,
      AppLocalizations.of(context)!.road_bike,
      AppLocalizations.of(context)!.transport_route_map,
      AppLocalizations.of(context)!.snowmobile,
      AppLocalizations.of(context)!.steamboat,
      AppLocalizations.of(context)!.tractor,
      AppLocalizations.of(context)!.tramway,
      AppLocalizations.of(context)!.transport_train,
      AppLocalizations.of(context)!.yacht,
    ];
  }

  List<String> clothes_Screen() {
    return [
      AppLocalizations.of(context)!.clothes_1,
      AppLocalizations.of(context)!.clothes_2,
      AppLocalizations.of(context)!.clothes_3,
      AppLocalizations.of(context)!.clothes_4,
      AppLocalizations.of(context)!.clothes_5,
      AppLocalizations.of(context)!.clothes_6,
      AppLocalizations.of(context)!.clothes_7,
      AppLocalizations.of(context)!.clothes_8,
      AppLocalizations.of(context)!.clothes_9,
      AppLocalizations.of(context)!.clothes_10,
      AppLocalizations.of(context)!.clothes_11,
      AppLocalizations.of(context)!.clothes_12,
      AppLocalizations.of(context)!.clothes_13,
      AppLocalizations.of(context)!.clothes_14,
      AppLocalizations.of(context)!.clothes_15,
      AppLocalizations.of(context)!.clothes_16,
      AppLocalizations.of(context)!.clothes_17,
      AppLocalizations.of(context)!.clothes_18,
      AppLocalizations.of(context)!.clothes_19,
      AppLocalizations.of(context)!.clothes_20,
    ];
  }

  List<String> hygene_Screen() {
    return [
      AppLocalizations.of(context)!.hygene_1,
      AppLocalizations.of(context)!.hygene_2,
      AppLocalizations.of(context)!.hygene_3,
      AppLocalizations.of(context)!.hygene_4,
      AppLocalizations.of(context)!.hygene_5,
      AppLocalizations.of(context)!.hygene_6,
      AppLocalizations.of(context)!.hygene_7,
      AppLocalizations.of(context)!.hygene_8,
      AppLocalizations.of(context)!.hygene_9,
      AppLocalizations.of(context)!.hygene_10,
      AppLocalizations.of(context)!.hygene_11,
      AppLocalizations.of(context)!.hygene_12,
      AppLocalizations.of(context)!.hygene_13,
      AppLocalizations.of(context)!.hygene_14,
      AppLocalizations.of(context)!.hygene_15,
      AppLocalizations.of(context)!.hygene_16,
      AppLocalizations.of(context)!.hygene_17,
      AppLocalizations.of(context)!.hygene_18,
      AppLocalizations.of(context)!.hygene_19,
      AppLocalizations.of(context)!.hygene_20,
    ];
  }

  List<String> fruits_Screen() {
    return [
      AppLocalizations.of(context)!.apple,
      AppLocalizations.of(context)!.apricot,
      AppLocalizations.of(context)!.banana,
      AppLocalizations.of(context)!.cherry,
      AppLocalizations.of(context)!.coconut,
      // AppLocalizations.of(context)!.green_apple,
      AppLocalizations.of(context)!.kiwi,
      AppLocalizations.of(context)!.lemon,
      AppLocalizations.of(context)!.lime,
      AppLocalizations.of(context)!.melon,
      AppLocalizations.of(context)!.orange,
      AppLocalizations.of(context)!.papaya,
      AppLocalizations.of(context)!.peach,
      AppLocalizations.of(context)!.pear,
      AppLocalizations.of(context)!.pineapple,
      AppLocalizations.of(context)!.plum,
      AppLocalizations.of(context)!.pomegranate,
      AppLocalizations.of(context)!.raspberry,
      AppLocalizations.of(context)!.red_apple,
      AppLocalizations.of(context)!.strawberry,
      AppLocalizations.of(context)!.watermelon,
    ];
  }

  List<String> vegetables_Screen() {
    return [
      AppLocalizations.of(context)!.vegetables_avocado,
      AppLocalizations.of(context)!.vegetables_bell_pepper,
      AppLocalizations.of(context)!.vegetables_broccoli,
      AppLocalizations.of(context)!.vegetables_cabbage,
      AppLocalizations.of(context)!.vegetables_carrot,
      AppLocalizations.of(context)!.vegetables_chili_pepper,
      AppLocalizations.of(context)!.vegetables_courgette,
      AppLocalizations.of(context)!.vegetables_cucumber,
      AppLocalizations.of(context)!.vegetables_eggplant,
      AppLocalizations.of(context)!.vegetables_garlic,
      AppLocalizations.of(context)!.vegetables_onion,
      AppLocalizations.of(context)!.vegetables_potato,
      AppLocalizations.of(context)!.vegetables_pumpkin,
      AppLocalizations.of(context)!.vegetables_salad,
      AppLocalizations.of(context)!.vegetables_tomato,
      AppLocalizations.of(context)!.vegetables_beetroot,
      AppLocalizations.of(context)!.vegetables_cauliflower,
      AppLocalizations.of(context)!.vegetables_corn,
      AppLocalizations.of(context)!.vegetables_parsley,
      AppLocalizations.of(context)!.vegetables_peas,
    ];
  }

  List<String> second_Hot_Dog_Screen() {
    return [
      AppLocalizations.of(context)!.second_course_barbecue,
      AppLocalizations.of(context)!.second_course_cheese,
      AppLocalizations.of(context)!.second_course_chicken,
      AppLocalizations.of(context)!.second_course_chorizo,
      AppLocalizations.of(context)!.second_course_cutlets,
      AppLocalizations.of(context)!.second_course_egg,
      AppLocalizations.of(context)!.second_course_english_breakfast,
      AppLocalizations.of(context)!.second_course_fish,
      AppLocalizations.of(context)!.second_course_fried_potatoes,
      AppLocalizations.of(context)!.second_course_kebab,
      AppLocalizations.of(context)!.second_course_meat_steak,
      AppLocalizations.of(context)!.second_course_paella,
      AppLocalizations.of(context)!.second_course_pasta,
      AppLocalizations.of(context)!.second_course_porridge,
      AppLocalizations.of(context)!.second_course_rice,
      AppLocalizations.of(context)!.second_course_salad,
      AppLocalizations.of(context)!.second_course_sausage,
      AppLocalizations.of(context)!.second_course_fish_steak,
      AppLocalizations.of(context)!.second_course_sushi,
      AppLocalizations.of(context)!.second_course_vegetables,
    ];
  }
}
