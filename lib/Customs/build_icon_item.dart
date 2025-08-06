import 'package:flutter/material.dart';

class BuildIconItem {
  Widget buildIconItem(
    String icon1,
  ) {
    return Padding(
      padding:  EdgeInsets.all(8.0),
      child: Container(
          width: 73,
          height: 73,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(70), color: Colors.white),
          child: icon1.startsWith('http')
              ? Padding(
                padding: const EdgeInsets.all(5.0),
                child: CircleAvatar(
                radius: 10,
                backgroundImage: NetworkImage(icon1)),
              )
              : Padding(
                padding: const EdgeInsets.all(11.0),
                child: Image.asset(icon1),
              )),
    );
  }
}
