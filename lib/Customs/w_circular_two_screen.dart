import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tellme/Utils/audio_player.dart';

import '../Utils/Constants/MyColors.dart';
import 'w_build_icon_item.dart';

class WCicularTwoScreen extends StatelessWidget {
  const WCicularTwoScreen({
    super.key,
    required this.items,
    required this.routsList,
    required this.centerRightImagePath,
    required this.centerLeftImagePath,
    required this.centeredRightItemNavigation,
    required this.centeredLeftItemNavigation,
    required this.onPressResponses,
    required this.onPressResponsesCenterRight,
    required this.onPressResponsesCenterLeft,
  });

  final List<String> items;
  final String centerRightImagePath;
  final String centerLeftImagePath;
  final String centeredRightItemNavigation;
  final String centeredLeftItemNavigation;
  final List<String> routsList;
  final List<String> onPressResponses;
  final String onPressResponsesCenterRight;
  final String onPressResponsesCenterLeft;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: Mycolors.backgroundGradient,
      ),
      child: Center(
        child: Stack(
          children: [
            // Center item
            Positioned(
              left: (MediaQuery.of(context).size.width / 2) -
                  MediaQuery.of(context).size.width * 0.015,
              top: (MediaQuery.of(context).size.height / 2) -
                  MediaQuery.of(context).size.height * 0.10,
              child: GestureDetector(
                onTap: () {
                  AudioPlayerClass()
                      .playAudio(context, onPressResponsesCenterRight);
                  Navigator.pushNamed(context, centeredRightItemNavigation);
                },
                child: WBuildIconItem().buildIconItem(centerRightImagePath),
              ),
            ),
            Positioned(
              left: (MediaQuery.of(context).size.width / 2) -
                  MediaQuery.of(context).size.width * 0.245,
              top: (MediaQuery.of(context).size.height / 2) -
                  MediaQuery.of(context).size.height * 0.10,
              child: GestureDetector(
                  onTap: () {
                    AudioPlayerClass()
                        .playAudio(context, onPressResponsesCenterLeft);
                    Navigator.pushNamed(context, centeredLeftItemNavigation);
                  },
                  child: WBuildIconItem().buildIconItem(centerLeftImagePath)),
            ),
            // Circular items
            ...List.generate(
              items.length,
              (index) {
                final angle = index * (2 * math.pi / items.length);
                final itemX =
                    MediaQuery.of(context).size.width * 0.35 * math.cos(angle);
                final itemY =
                    MediaQuery.of(context).size.width * 0.35 * math.sin(angle);
                return Positioned(
                  left: itemX +
                      (MediaQuery.of(context).size.width / 2) -
                      MediaQuery.of(context).size.width * 0.13,
                  top: itemY +
                      (MediaQuery.of(context).size.height / 2) -
                      MediaQuery.of(context).size.height * 0.10,
                  child: GestureDetector(
                    onTap: () async {
                      AudioPlayerClass()
                          .playAudio(context, onPressResponses[index]);
                      Navigator.pushNamed(context, routsList[index]);
                    },
                    child: WBuildIconItem().buildIconItem(items[index]),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
