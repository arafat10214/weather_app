 import 'package:flutter/material.dart';


final ThemeData darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Colors.black,


  //=================== Text Theme =====================
  textTheme: TextTheme(

    displaySmall: TextStyle(
      fontSize: 34,
      fontWeight: FontWeight.bold,
    ),

    headlineSmall: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.bold,
      color: Colors.white54,
    ),

    titleMedium:  TextStyle(
      fontWeight: FontWeight.w400,
      fontSize: 16,
      color: Colors.white,
    ),

    bodySmall: TextStyle(
      fontSize: 12,
      color: Colors.blue,
      fontWeight: FontWeight.w400,
    ),

  ),

);