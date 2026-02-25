import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/custom_decor.dart';
import 'package:simple_gradient_text/simple_gradient_text.dart';
import 'package:tea_house_project/utils/extension_utils.dart';

class ClientReviewCard extends StatelessWidget {
  const ClientReviewCard({super.key, required this.devicewidth});

  final double devicewidth;

  @override
  Widget build(BuildContext context) {
    final double minimizedCardHeight = 650 + 50;
    final double defaultCardHeight = 650;
    final double minimizedCardWidth = devicewidth - 20;
    final double defaultCardWidth = 1140;
    return Container(
      height: (devicewidth < 1140) ? minimizedCardHeight : defaultCardHeight,
      width: (devicewidth < 1140) ? minimizedCardWidth : defaultCardWidth,
      decoration: BoxDecoration(
        borderRadius: .circular(10),
        gradient: CustomDecor.redOrangeGradient,
      ),
      child: Stack(
        children: [
          Positioned(
            bottom: 0,
            left: 170,
            child: Image.asset('assets/images/watermark_logo.png'),
          ),
          Positioned(
            top: (devicewidth < defaultCardWidth)
                ? defaultCardWidth * 0
                : defaultCardWidth * .075,
            right: defaultCardWidth * .0614,
            child: SizedBox(
              height: (480),
              width: (devicewidth < defaultCardWidth) ? 300 : 524,
              // height: 480,
              // width: 524,
              child: Image.asset('assets/images/client_review.png'),
            ),
          ),
          Positioned(
            bottom: minimizedCardHeight * .015,
            left: minimizedCardWidth * .0421,
            child: SizedBox(
              height: 341,
              width: (devicewidth < defaultCardWidth) ? 400 : 440,
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "Meet Our Super\nClients",
                    style: GoogleFonts.manrope(
                      fontSize: 45,
                      color: Colors.white,
                      fontWeight: .bold,
                    ),
                  ),
                  10.hb,
                  Text(
                    "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form, by injected humour, or randomised words which don't look even slightly believable. ",
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  10.hb,
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      fixedSize: Size(139, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(10),
                      ),
                    ),
                    child: GradientText(
                      "Show All",
                      colors: [
                        Color.fromRGBO(255, 137, 56, 1.0),
                        Color.fromRGBO(255, 0, 0, 1.0),
                      ],
                      style: GoogleFonts.manrope(fontSize: 20),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
