import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import 'package:space_app/colors_App.dart';
import 'package:space_app/planetsdetails.dart';

class summaryplanets extends StatelessWidget {
  final PageController controller = PageController();
  final ValueNotifier<int> currentIndex = ValueNotifier(0);

  final List<String> planets = [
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

  final List<String> images = [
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

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      controller: controller,
      itemCount: planets.length,
      allowImplicitScrolling: true,
      onPageChanged: (index) {
        currentIndex.value = index;
      },
      itemBuilder: (BuildContext context, int index) {
        return Container(color: Colors.black,
          child: Column(
            children: [
              Expanded(
                child: ModelViewer(
                  key: ValueKey(images[index]),
                  src: images[index],
                  loading: Loading.eager,
                  autoRotate: true,
                  cameraControls: true,
                  backgroundColor:  Colors.black,

                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    onPressed: index > 0
                        ? () {
                      controller.previousPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                        : null,
                    icon: const Icon(
                      Icons.arrow_back,
                      color: colors_App.redColor,
                    ),
                  ),
                  Text(
                    planets[index],
                    style: TextStyle(
                      fontSize: 36,
                      color: colors_App.whiteColor,
                    ),
                  ),
                  IconButton(
                    onPressed: index < planets.length - 1
                        ? () {
                      controller.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                        : null,
                    icon: const Icon(
                      Icons.arrow_forward,
                      color: colors_App.redColor,
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  width: 350,
                  height: 60,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(
                        builder: (_) => planetsdatails(index: index),
                      ), );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colors_App.redColor,
                    ),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [SizedBox(width: 30,),
                        Text(
                          "Explore  ${planets[index]}",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: colors_App.whiteColor,
                          ),
                        ),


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
        );
      },
    );
  }
}