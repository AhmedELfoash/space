import 'package:flutter/material.dart';
import 'package:space_app/explore.dart';
import 'package:space_app/mainScreen.dart';
import 'package:space_app/planetsdetails.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false,
home:mainScreen() ,initialRoute: "/",
      routes: {
      "mainscreenroute":(context)=>mainScreen(),
        "exploreroute":(context)=>explore(),
        "detailsroute":(context)=>planetsdatails()

      },
);}}

