import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:tellme/Utils/audio_player.dart';

import '../Utils/Constants/MyColors.dart';
import 'build_icon_item.dart';

class CicularTwoScreen extends StatelessWidget {
  const CicularTwoScreen({
    super.key,
    required this.listItemsleft,
    required this.listItemsTop,
    required this.radius,
    required this.items,
    required this.centerRightItemLeft,
    required this.centerRightItemtop,
    required this.centerLeftItemLeft,
    required this.centerLeftItemtop,
    required this.routsList,
    required this.centerRightImagePath,
    required this.centerLeftImagePath,
    required this.centeredRightItemNavigation,
    required this.centeredLeftItemNavigation,
    required this.onPressResponses,
    required this.onPressResponsesCenterRight,
    required this.onPressResponsesCenterLeft,
  });

  final double centerRightItemLeft;
  final double centerRightItemtop;
  final double centerLeftItemLeft;
  final double centerLeftItemtop;
  final double listItemsleft;
  final double listItemsTop;
  final double radius;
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
              left:
                  (MediaQuery.of(context).size.width / 2) - centerRightItemLeft,
              top: (MediaQuery.of(context).size.height / 2.4) -
                  centerRightItemtop,
              child: GestureDetector(
                onTap: () {
                  AudioPlayerClass()
                      .playAudio(context, onPressResponsesCenterRight);
                  Navigator.pushNamed(context, centeredRightItemNavigation);
                },
                child: BuildIconItem().buildIconItem(centerRightImagePath),
              ),
            ),
            Positioned(
              left:
                  (MediaQuery.of(context).size.width / 2) - centerLeftItemLeft,
              top: (MediaQuery.of(context).size.height / 2.4) -
                  centerLeftItemtop,
              child: GestureDetector(
                  onTap: () {
                    AudioPlayerClass()
                        .playAudio(context, onPressResponsesCenterLeft);
                    Navigator.pushNamed(context, centeredLeftItemNavigation);
                  },
                  child: BuildIconItem().buildIconItem(centerLeftImagePath)),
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
                      (MediaQuery.of(context).size.height / 2.4) -
                      listItemsTop,
                  child: GestureDetector(
                    onTap: () async {
                      AudioPlayerClass()
                          .playAudio(context, onPressResponses[index]);
                      Navigator.pushNamed(context, routsList[index]);
                    },
                    child: BuildIconItem().buildIconItem(items[index]),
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
