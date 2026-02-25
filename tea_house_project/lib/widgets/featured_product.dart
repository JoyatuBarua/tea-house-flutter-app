import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tea_house_project/utils/extension_utils.dart';
import 'package:tea_house_project/utils/custom_decor.dart';

class FeaturedProduct extends StatelessWidget {
  final List<Map<String, String>> products;
  final VoidCallback onclick;
  const FeaturedProduct({
    super.key,
    required this.products,
    required this.onclick,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 0, right: 0),
      child: Wrap(
        spacing: 20,
        runSpacing: 20,
        children: products.map((product) {
          return Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: .circular(10),
                gradient: LinearGradient(
                  begin: .topCenter,
                  end: .bottomCenter,
                  colors: [
                    Color.fromRGBO(244, 244, 244, 1),
                    Color.fromRGBO(244, 244, 244, 200),
                  ],
                ),
              ),
              height: 350,
              width: 267,
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Image.asset(product["image"].toString()),
                  12.hb,
                  Text(
                    product["title"].toString(),
                    style: GoogleFonts.manrope(
                      color: Colors.black,
                      fontWeight: .w800,
                      fontSize: 25,
                    ),
                  ),
                  Text(
                    product["description1"].toString(),
                    style: GoogleFonts.manrope(
                      fontWeight: .w800,
                      fontSize: 16,
                      color: CustomDecor.secondaryColor,
                    ),
                  ),
                  Text(
                    product["description2"].toString(),
                    style: GoogleFonts.manrope(
                      fontWeight: .w800,
                      fontSize: 16,
                      color: CustomDecor.secondaryColor,
                    ),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
