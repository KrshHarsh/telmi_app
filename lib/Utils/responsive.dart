import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ResponsiveClass{
  final BuildContext context;
  ResponsiveClass(this.context);
  bool isWatch(){
    double screenWidth = MediaQuery.of(context).size.width;
    double screenheight = MediaQuery.of(context).size.height;
    if(screenWidth <= 460 && screenheight <= 460){
      return true;
    }else{
      return false;
    }
  }
}