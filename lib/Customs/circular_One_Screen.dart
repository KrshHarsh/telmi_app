import 'dart:developer';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../Utils/Constants/MyColors.dart';
import 'build_icon_item.dart';

class CicularOneScreen extends StatelessWidget {
  const CicularOneScreen({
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
              child: Container(
                width: 120,
                height: 120,
                child: Center(child: Image.asset(centerImagePath)),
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
                      log("On press responses ${onPressResponses[index]}");

                      Navigator.pushNamed(context, routsList[index]);
                    },
                    child: BuildIconItem().buildIconItem(items[index]),
                  ),
                );
              },
            ),
            Positioned(
                bottom: 10,
                right: 2,
                left: 2,
                child: Padding(
                  padding: EdgeInsets.all(
                    MediaQuery.of(context).size.width * 0.06,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, "/uloadedDataShow");
                    },
                    child: Container(
                      width: MediaQuery.of(context).size.width,
                      height: MediaQuery.of(context).size.height * 0.05,
                      decoration: BoxDecoration(
                          color: const Color(0xff02076b),
                          borderRadius: BorderRadius.circular(5)),
                      child: const Center(
                        child: Text(
                          "PERSONALIZE ICONS",
                          style: TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}
