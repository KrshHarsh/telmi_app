import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../Utils/Constants/MyColors.dart';
import '../Utils/audio_player.dart';
import 'w_build_icon_item.dart';

class WCicularOneScreen extends StatelessWidget {
  const WCicularOneScreen({
    super.key,
    required this.centerItemLeft,
    required this.centerItemtop,
    required this.listItemsleft,
    required this.listItemsTop,
    required this.radius,
    required this.items,
    required this.centerImagePath,
    required this.routsList,
    required this.onPressResponses,
    required this.onPressResponsesCenter,
  });

  final double centerItemLeft;
  final double centerItemtop;
  final double listItemsleft;
  final double listItemsTop;
  final double radius;
  final List<String> items;
  final String centerImagePath;
  final String onPressResponsesCenter;
  final List<String> routsList;
  final List<String> onPressResponses;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: Mycolors.backgroundGradient),
      child: Center(
        child: Stack(
          children: [
            // Center item
            Positioned(
              left: (MediaQuery.of(context).size.width / 2) - centerItemLeft,
              top: (MediaQuery.of(context).size.height / 2) - centerItemtop,
              child: GestureDetector(
                // onTap: () async {
                //   Navigator.pushNamed(context, centeredItemNavigation);
                //   AudioPlayerClass().playAudio(onPressResponsesCenter);
                //   FirebaseAuth.instance.signOut();
                // },
                child: Container(
                  width: MediaQuery.of(context).size.width * 0.32,
                  height: MediaQuery.of(context).size.height * 0.32,
                  child: Center(child: Image.asset(centerImagePath)),
                ),
              ),
            ),
            // Circular items
            ...List.generate(
              items.length,
              (index) {
                final angle = index * (2 * math.pi / items.length);
                final itemX = radius * math.cos(angle);
                final itemY = radius * math.sin(angle);
                return Positioned(
                  left: itemX +
                      (MediaQuery.of(context).size.width / 2) -
                      listItemsleft,
                  top: itemY +
                      (MediaQuery.of(context).size.height / 2) -
                      listItemsTop,
                  child: GestureDetector(
                    onTap: () async {
                      AudioPlayerClass()
                          .playAudio(context, onPressResponses[index]);
                      Navigator.pushReplacementNamed(context, routsList[index]);
                    },
                    child: WBuildIconItem().buildIconItem(items[index]),
                  ),
                );
              },
            ),
            Positioned(
                bottom: 0,
                left: MediaQuery.of(context).size.width / 3,
                child: IconButton(
                  onPressed: () {
                    Navigator.pushNamed(context, "/wuloadedDataShow");
                  },
                  icon: Icon(
                    Icons.add_a_photo,
                    color: Colors.white,
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
