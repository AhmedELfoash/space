import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import 'colors_App.dart';

class planetsdatails extends StatelessWidget {
  final int index;

  planetsdatails({super.key, this.index = 0});

  final List<String> planetNames = [
    "Earth",
    "Sun",
    "Venus",
    "Mercury",
    "Mars",
    "Jupiter",
    "Saturn",
    "Uranus",
    "Neptune",
  ];



  final List<String> planetModels = [
    "assets/images/earth.glb",
    "assets/images/sun.glb",
    "assets/images/venus.glb",
    "assets/images/mercury.glb",
    "assets/images/mars.glb",
    "assets/images/jupiter.glb",
    "assets/images/saturn.glb",
    "assets/images/uranus.glb",
    "assets/images/neptune.glb",
  ];

  final List<String> planetTitles = [
    "Earth: Our Blue Marble",
    "The Sun: Our Solar System's Star",
    "Venus: Earth's Toxic Twin",
    "Mercury: The Closest Planet",
    "Mars: The Red Planet",
    "Jupiter: The Gas Giant",
    "Saturn: The Ringed Planet",
    "Uranus: The Tilted Planet",
    "Neptune: The Distant World",
  ];

  final List<String> planetAbout = [

    "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",


    "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",


    "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance.",

    "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies.",


    "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface.",


    "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life.",


    "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers.",


    "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color.",


    "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.",
  ];

  final List<String> planetDistance = [
    "149,598,026",
    "0",
    "108,209,072",
    "57,909,227",
    "227,943,824",
    "778,547,669",
    "1,426,666,422",
    "2,870,990,000",
    "4,498,252,900",
  ];

  final List<String> planetDayLength = [
    "23.93",
    "0",
    "5,832.20",
    "1,407.60",
    "24.62",
    "9.92",
    "10.66",
    "17.24",
    "16.11",
  ];

  final List<String> planetOrbitalPeriod = [
    "1",
    "0",
    "0.62",
    "0.24",
    "1.88",
    "11.86",
    "29.46",
    "84.01",
    "164.8",
  ];

  final List<String> planetRadius = [
    "6,371",
    "695700",
    "6,051.80",
    "2,439.70",
    "3,389.50",
    "69,911",
    "58,232",
    "25,362",
    "24,622",
  ];

  final List<String> planetMass = [
    "5.972 × 10²⁴",
    "1.989 × 10³⁰",
    "4.867 × 10²⁴",
    "3.301 × 10²³",
    "6.39 × 10²³",
    "1.898 × 10²⁷",
    "5.683 × 10²⁶",
    "8.681 × 10²⁵",
    "1.024 × 10²⁶",
  ];

  final List<String> planetGravity = [
    "9.81",
    "274",
    "8.87",
    "3.7",
    "3.71",
    "24.79",
    "10.44",
    "8.69",
    "11.15",
  ];

  final List<String> planetSurfaceArea = [
    "5.10 × 10⁸",
    "6.09 × 10¹²",
    "4.60 × 10⁸",
    "7.48 × 10⁷",
    "1.45 × 10⁸",
    "6.21 × 10¹⁵",
    "4.27 × 10¹⁵",
    "8.1 × 10¹⁵",
    "7.65 × 10¹⁵",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar( leading: Align(
        alignment: Alignment.topLeft,
        child: 
        Padding(
          padding: const EdgeInsets.only(left: 16,top: 5),
          child:  
          Container( width: 70,
            height: 70,

            decoration: BoxDecoration(
              color: colors_App.redColor,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: colors_App.whiteColor),
              onPressed: () => Navigator.pop(context),
            ),
          ),
         
        ),
      ),
        automaticallyImplyLeading: false,

        toolbarHeight: 250,
        flexibleSpace: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset("assets/images/Rectangle 4.png", fit: BoxFit.cover),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
            Column(
              spacing: 100,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 140, top: 50),
                  child: Text(
                    planetNames[index],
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
                    planetTitles[index],
                    style: TextStyle(
                      fontSize: 24,
                      color: colors_App.whiteColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              child: ModelViewer(
                key: ValueKey(planetModels[index]),
                src: planetModels[index],
                loading: Loading.eager,
                autoRotate: true,
                cameraControls: true,
                backgroundColor: Colors.black,
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, bottom: 8),
              child: Text(
                "About",
                style: TextStyle(
                  fontSize: 20,
                  color: colors_App.whiteColor,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Text(
                planetAbout[index],
                style: TextStyle(
                  fontSize: 16,
                  color: colors_App.whiteColor,
                ),
              ),
            ),
            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Distance from Sun (km)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetDistance[index]}"),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Length of Day (hours)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetDayLength[index]}"),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Orbital Period (Earth years)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetOrbitalPeriod[index]}"),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Radius (km)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetRadius[index]}"),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Mass (kg)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetMass[index]}"),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Gravity (m/s²)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetGravity[index]}"),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 20, right: 20, bottom: 12),
              child: Text.rich(
                TextSpan(
                  style: TextStyle(fontSize: 16, color: colors_App.whiteColor),
                  children: [
                    TextSpan(
                      text: "Surface Area (km²)",
                      style: TextStyle(
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                    TextSpan(text: " : ${planetSurfaceArea[index]}"),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}