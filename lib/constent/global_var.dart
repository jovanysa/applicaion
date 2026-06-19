import 'package:flutter/material.dart';

class Global{
  static const appBarcolor = LinearGradient(
    colors: [
      Color.fromARGB(255, 29, 201, 192),
      Color.fromARGB(255, 125, 221, 216),
    ],
 stops:[0.5 ,1.0] );
 static const secondarycolor = Color.fromRGBO(255, 153, 0, 1);
 static const backgroundcolor = Colors.white;
 static const Color graybackground = Color(0xffebecee);
static const unselectedbarcolor = Colors.black;
static var selectedbarcolor = Colors.cyan[800];
}