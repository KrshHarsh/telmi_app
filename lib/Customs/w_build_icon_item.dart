import 'package:flutter/material.dart';

class WBuildIconItem {
  Widget buildIconItem(
    String icon1,
  ) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(70), color: Colors.white),
          child: Padding(
            padding: EdgeInsets.all(7),
            child: icon1.startsWith('http')
                ? Image.network(icon1)
                : Image.asset(icon1),
          )),
    );
  }
}
