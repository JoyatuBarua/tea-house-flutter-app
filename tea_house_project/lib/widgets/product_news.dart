import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tea_house_project/utils/extension_utils.dart';
import 'package:tea_house_project/utils/custom_decor.dart';

class ProductNews extends StatelessWidget {
  final List<Map<String, String>> newsItems;
  final VoidCallback onclick;
  const ProductNews({
    super.key,
    required this.newsItems,
    required this.onclick,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: newsItems.map((item) {
        return InkWell(
          onTap: () => () {},
          child: Container(
            decoration: BoxDecoration(
              borderRadius: .circular(10),
              border: Border.all(
                color: const Color.fromARGB(255, 171, 145, 145),
              ),
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Container(
                  decoration: BoxDecoration(borderRadius: .circular(10)),
                  child: Image.asset(item['image']!),
                ),
                10.hb,
                Text(
                  item['datepublished']!,
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    color: CustomDecor.secondaryColor,
                  ),
                ),
                10.hb,
                Text(
                  item['title']!,
                  style: GoogleFonts.manrope(
                    fontWeight: .w900,
                    fontSize: 20,
                    color: Colors.black,
                  ),
                ),
                10.hb,
                Text(
                  item['description']!,
                  style: GoogleFonts.manrope(
                    fontSize: 16,
                    color: CustomDecor.secondaryColor,
                  ),
                ),
                10.hb,
                TextButton(
                  style: TextButton.styleFrom(padding: .zero),
                  onPressed: () {},
                  child: Text(
                    "Learn More",
                    style: GoogleFonts.manrope(
                      fontSize: 16,
                      color: Colors.black,
                      fontWeight: .bold,
                    ),
                  ),
                ),
              ],
            ).withPadding(20),
          ),
        );
      }).toList(),
    );
  }
}
