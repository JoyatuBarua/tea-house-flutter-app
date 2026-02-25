import 'package:flutter/material.dart';
import 'package:tea_house_project/utils/extension_utils.dart';

class ImageStack extends StatelessWidget {
  final double height;
  final double width;
  const ImageStack({super.key, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    final double currentWidth;
    // final double currentHeight;
    final double defaultStackBoxWidth = 450;
    final double defaultStackBoxHeight = 500;
    final double minimizedStackBoxWidth = width;
    // final double minimizedStackBoxHeight = 500;
    return SizedBox(
      height: defaultStackBoxHeight, //500
      width: (width < defaultStackBoxWidth)
          ? currentWidth = minimizedStackBoxWidth
          : currentWidth = defaultStackBoxWidth, //450
      child: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            child: Container(
              height: 130,
              width: currentWidth * .466,
              decoration: BoxDecoration(
                borderRadius: .circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(255, 0, 0, .612),
                    Color.fromRGBO(255, 137, 56, .510),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              height: 350,
              width: currentWidth * .466,
              decoration: BoxDecoration(
                borderRadius: .circular(20),
                color: Color.fromRGBO(230, 165, 35, .25),
              ),
              child: Image.asset('assets/images/description_photo_1.png'),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            child: Container(
              height: 350,
              width: currentWidth * .466,
              decoration: BoxDecoration(
                borderRadius: .circular(20),
                color: Color.fromRGBO(87, 118, 57, .25),
              ),
              child: Image.asset('assets/images/description_photo_2.png'),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              height: 130,
              width: currentWidth * .466,
              decoration: BoxDecoration(
                borderRadius: .circular(20),
                gradient: LinearGradient(
                  colors: [
                    Color.fromRGBO(217, 217, 217, 1.0),
                    Color.fromRGBO(255, 255, 255, 0),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    ).withPadding(10);
  }
}
