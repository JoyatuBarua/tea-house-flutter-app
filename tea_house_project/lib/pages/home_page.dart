import 'package:flutter/material.dart';
import '../widgets/image_stack.dart';
import 'package:tea_house_project/utils/extension_utils.dart';
import '../widgets/featured_product.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/header.dart';
import '../widgets/footer.dart';
import '../widgets/product_news.dart';
import '../utils/lists.dart';
import '../utils/custom_decor.dart';
import 'package:tea_house_project/widgets/client_review_card.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();
  List<Map<String, String>> products = Lists.products;

  List<Map<String, String>> newsItems = Lists.newsItems;

  @override
  Widget build(BuildContext context) {
    final double deviceheight = MediaQuery.of(context).size.height;
    final double devicewidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,

      body: SingleChildScrollView(
        scrollDirection: .vertical,
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Header( devicewidth: devicewidth),
            (devicewidth * .08).hb,

            Text(
              "Our Featured Products",
              textAlign: .center,
              style: GoogleFonts.manrope(
                color: Colors.black,
                fontWeight: .bold,
                fontSize: 45,
              ),
            ),
            30.hb,
            Text(
              "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form,\nby injected humour, or randomised words which don't look even slightly believable.",
              textAlign: .center,
              style: GoogleFonts.manrope(
                color: CustomDecor.secondaryColor,
                fontSize: 16,
              ),
            ).withPadding(10),

            30.hb,
            FeaturedProduct(products: products, onclick: () => () {}),

            (devicewidth * .1).hb,
            Padding(
              padding: const EdgeInsets.only(left: 0, right: 0),
              child: SizedBox(
                // width: 1140,
                child: Wrap(
                  // mainAxisAlignment: .spaceBetween,
                  children: [
                    ImageStack(height: deviceheight, width: devicewidth),
                    20.wb,
                    SizedBox(
                      // height: 521,
                      width: 582,
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Green Tea, Freshly\nPresented",
                            style: GoogleFonts.manrope(
                              fontWeight: .w800,
                              fontSize: 45,
                              color: Colors.black,
                            ),
                          ),
                          20.hb,

                          Text(
                            "The meaning of gong cha is chanese is to provide the best tea to emperor from all possessions . It represents the highest quality and self expectation. Establishing in 2006, Gong cha had been deeply appreciated by its custoers  because of good words of mouth and unique customized service orginated from Taiwan.",
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              color: CustomDecor.secondaryColor,
                            ),
                          ),
                          20.hb,
                          Text(
                            "Unique Taste",
                            style: GoogleFonts.manrope(
                              fontWeight: .w800,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                          10.hb,
                          Text(
                            "A Unique and different style from other teapots gives a\nluxurious and minimalist impression",
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              color: CustomDecor.secondaryColor,
                            ),
                          ),
                          20.hb,
                          Text(
                            "Premium Quality",
                            style: GoogleFonts.manrope(
                              fontWeight: .w800,
                              fontSize: 20,
                              color: Colors.black,
                            ),
                          ),
                          10.hb,
                          Text(
                            "Premium Quality that makes tea more elegant and more\ndurable when you use it.",
                            style: GoogleFonts.manrope(
                              fontSize: 16,
                              color: CustomDecor.secondaryColor,
                            ),
                          ),
                        ],
                      ),
                    ).withPadding(20),
                  ],
                ),
              ),
            ),
            (devicewidth * .1).hb,

            ClientReviewCard(devicewidth: devicewidth).withPadding(10),
            (devicewidth * .1).hb,

            Text(
              "News & Events",
              style: GoogleFonts.manrope(
                color: Colors.black,
                fontWeight: .bold,
                fontSize: 45,
              ),
            ),
            30.hb,
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Text(
                "There are many variations of passages of Lorem Ipsum available, but the majority have suffered alteration in some form,\nby injected humour, or randomised words which don't look even slightly believable. ",
                textAlign: .center,
                style: GoogleFonts.manrope(
                  color: CustomDecor.secondaryColor,
                  fontSize: 16,
                ),
              ),
            ),
            30.hb,

            ProductNews(newsItems: newsItems, onclick: () => () {}),
            (devicewidth * .1).hb,

            Footer(
              email: _email,
              formKey: _formKey,
              height: deviceheight,
              width: devicewidth,
            ),
          ],
        ),
      ),
    );
  }
}
