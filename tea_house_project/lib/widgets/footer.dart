import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tea_house_project/utils/extension_utils.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:tea_house_project/utils/custom_decor.dart';

class Footer extends StatelessWidget {
  final formKey;
  final TextEditingController email;
  final double height;
  final double width;
  const Footer({
    super.key,
    required this.email,
    required this.formKey,
    required this.height,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromRGBO(206, 177, 177, 0.612),
            Color.fromRGBO(239, 155, 99, 0.51),
          ],
        ),
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: width * .1,
          right: width * .1,
          top: 50,
          bottom: 50,
          // bottom: 150
        ),
        child: SizedBox(
          child: Column(
            crossAxisAlignment: .center,
            children: [
              Padding(
                padding: const EdgeInsets.all(0),
                child: Wrap(
                  spacing: 20,
                  children: [
                    Align(
                      alignment: .centerLeft,
                      child: Image.asset('assets/images/logo.png'),
                    ),

                    Align(
                      alignment: .centerRight,
                      child: SizedBox(
                        child: Wrap(
                          runSpacing: 10,
                          spacing: 10,
                          children: [
                            Text(
                              "Ready to get started?",
                              style: GoogleFonts.manrope(
                                fontSize: (width < 450) ? 16 : 20,
                                color: CustomDecor.secondaryColor,
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: CustomDecor.redOrangeGradient,
                                borderRadius: .circular(10),
                              ),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  padding: .zero,
                                  // Size(150, 64),
                                  minimumSize: (width < 450)
                                      ? Size(120, 50)
                                      : Size(150, 64),
                                  // fixedSize: Size(200, 64),
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: .circular(10),
                                  ),
                                ),
                                child: Text(
                                  "Explore More",
                                  style: GoogleFonts.manrope(
                                    color: Colors.white,
                                    fontSize: (width < 450) ? 16 : 20,
                                    fontWeight: .bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              50.hb,
              Wrap(
                // mainAxisAlignment: .spaceBetween,
                spacing: width * .1,
                runSpacing: height * .04,
                children: [
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Quick Links",
                        style: GoogleFonts.manrope(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: .bold,
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Home",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "About Us",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Insurance",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Privacy Policy",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Our Services",
                        style: GoogleFonts.manrope(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: .bold,
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Life Insurance",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Car Insurance",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Health Insurance",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "House Insurance",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Help",
                        style: GoogleFonts.manrope(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: .bold,
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "FAQs",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                      10.hb,
                      InkWell(
                        onTap: () => () {},
                        child: Text(
                          "Contact Us",
                          style: GoogleFonts.manrope(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),

                  Form(
                    key: formKey,

                    child: Column(
                      crossAxisAlignment: .start,
                      children: [
                        Text(
                          "Subscribe to our\nnewsletter",
                          style: GoogleFonts.manrope(
                            fontSize: (width < 450) ? 20 : 24,
                            color: Colors.black,
                            fontWeight: .bold,
                          ),
                        ),
                        20.hb,
                        SizedBox(
                          height: 48,
                          width: (width < 450) ? 200 : 300,
                          child: TextFormField(
                            controller: email,
                            decoration: InputDecoration(
                              hint: Text(
                                "Email address",
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 14,
                                  color: Colors.black,
                                ),
                              ),
                              suffixIcon: Container(
                                width: 10,
                                height: 10,
                                decoration: BoxDecoration(
                                  shape: .circle,
                                  gradient: CustomDecor.redOrangeGradient,
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    Icons.arrow_forward_ios_sharp,
                                    size: 20,
                                  ),
                                  color: Colors.white,

                                  onPressed: () {},
                                ),
                              ),
                            ),
                          ),
                        ),

                        12.hb,
                        SizedBox(
                          height: 24,
                          width: 120,
                          child: Row(
                            mainAxisAlignment: .spaceEvenly,
                            children: [
                              Icon(
                                Icons.facebook_outlined,
                                color: Colors.black,
                                size: 24,
                              ),
                              FaIcon(
                                FontAwesomeIcons.xTwitter,
                                color: Colors.black,
                                size: 24,
                              ),
                              FaIcon(
                                FontAwesomeIcons.instagram,
                                color: Colors.black,
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              50.hb,
              Text(
                "© 2027 UIDesign.to - All rights reserved.",
                style: GoogleFonts.manrope(fontSize: 16, color: Colors.black),
              ),
              20.hb,
            ],
          ),
        ),
      ),
    );
  }
}
