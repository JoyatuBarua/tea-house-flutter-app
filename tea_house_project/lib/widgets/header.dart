import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tea_house_project/utils/extension_utils.dart';
import 'package:tea_house_project/utils/custom_decor.dart';

class Header extends StatelessWidget {
  final double devicewidth;
  const Header({super.key, required this.devicewidth});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.only(top: 70, left: 20, right: 20),
      child: Wrap(
        runSpacing: 20,

        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Text(
                "It's good\ntea time at The\nTea House",
                style: GoogleFonts.manrope(
                  color: Colors.black,
                  fontSize: (width < 450) ? 60 : 80,
                  wordSpacing: 0,
                  fontWeight: .bold,
                ),
              ),
              10.hb,
              Text(
                "Tea and Botanical Solutions Supplier Give Optimum\nSatisfaction To Your Taste Buds.",
                style: GoogleFonts.manrope(
                  color: CustomDecor.secondaryColor,
                  // color: Colors.black,
                  fontSize: 18,
                  wordSpacing: 0,
                  fontWeight: .bold,
                ),
              ),
              20.hb,
              Container(
                decoration: BoxDecoration(
                  gradient: CustomDecor.redOrangeGradient,
                  borderRadius: .circular(10),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    print(devicewidth);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: .zero,
                    fixedSize: Size(200, 64),
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(borderRadius: .circular(10)),
                  ),
                  child: Row(
                    mainAxisAlignment: .center,
                    children: [
                      Text(
                        "Explore More",
                        style: GoogleFonts.manrope(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: .bold,
                        ),
                      ),
                      Transform.rotate(
                        angle: 45,
                        child: Icon(
                          Icons.arrow_upward,
                          size: 30,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          10.wb,
          Column(
            crossAxisAlignment: .end,
            children: [
              SizedBox(
                height: 500,
                width: 655,
                // color: Colors.blue,
                child: Stack(
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      child: SizedBox(
                        width: (devicewidth < 655) ? devicewidth : 655,
                        child: Image.asset(
                          'assets/images/top_product_image.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Positioned(
                      // bottom: .2 * .69,
                      top: (devicewidth < 655) ? 220 : 345,
                      // bottom: 0,
                      left: 40,
                      child: SizedBox(
                        width: (devicewidth < 655)
                            ? (355 / 655) * devicewidth
                            : 355,
                        child: Image.asset('assets/images/trust_pilot.png'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
