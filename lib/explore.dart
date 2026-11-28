
import 'package:flutter/material.dart';
import 'package:space_app/colors_App.dart';
import 'package:space_app/summaryplanets.dart';

class explore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor:  Colors.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 250,
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              "assets/images/Rectangle 4.png",
              fit: BoxFit.fill,
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.transparent,
                    Colors.black.withOpacity(0.8),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Column(
              spacing: 140,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 120, top: 10),
                  child: Text(
                    "explore",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 36,
                      color: colors_App.whiteColor,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 20),
                  child: Text(
                    "Which Planet \nWould you like to explore",
                    style: TextStyle(
                      fontSize: 20,
                      color: colors_App.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: Container(color: colors_App.blackColor,
        child: Column(
          children: [
            Expanded(
              child: summaryplanets(),
            ),


          ],
        ),
      ),
    );
  }
}
