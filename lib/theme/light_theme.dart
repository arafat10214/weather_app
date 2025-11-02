import 'package:flutter/material.dart';

final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.white,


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
            color: Colors.black54,
        ),

        titleMedium:  TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: 16,
            color: Colors.black,
        ),

        bodySmall: TextStyle(
            fontSize: 12,
            color: Colors.blue,
            fontWeight: FontWeight.w400,
        ),

    ),


);