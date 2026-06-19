import 'package:flutter/material.dart';
import 'package:flutter_application_1/features/auth/screens/auth_screen.dart';

Route<dynamic> generateRoute(RouteSettings routeSettings){
  switch(routeSettings.name){
    case AuthScreen.routeName:
    return MaterialPageRoute(builder: (context) => AuthScreen());
    default:
    return MaterialPageRoute(builder: (_) => Scaffold(body: Center(child: Text('Error'),),),);
  }
}