import 'package:flutter/material.dart';
import 'package:space_app/colors_App.dart';

class mainScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Colors.black,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Frame 1.png"),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              SizedBox(height: 240),
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: Text(
                  "Explore\nThe\nUniverse",
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: colors_App.whiteColor,
                  ),
                ),
              ),
              Spacer(),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Container(
                  width: 350,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.of(context).pushNamed("exploreroute");
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors_App.redColor,
                    ),
                    child: Row(
                      children: [
                        Text(
                          "Explore",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colors_App.whiteColor,
                          ),
                        ),
                        SizedBox(width: 190),

                        Icon(
                          Icons.arrow_forward,
                          size: 24,
                          color: colors_App.whiteColor,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
