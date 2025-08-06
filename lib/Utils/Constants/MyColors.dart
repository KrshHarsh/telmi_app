import 'package:flutter/material.dart';

class Mycolors{
  static final RadialGradient backgroundGradient = RadialGradient(
    center: Alignment.center,
    radius: 0.9,
    colors: [
      Colors.blue.shade900,
      Colors.black,
    ],
    stops: [0.1, 120.0],
  );
}