import 'package:jiffy/jiffy.dart';

class Lists {
  static var jiffy = Jiffy.now().add(days: 1);
  static String dateToday = jiffy.yMMMMd;
  static List<Map<String, String>> products = [
    {
      "title": "Milk Tea",
      "description1": "Creamer could be replaced",
      "description2": "by fresh milk",
      "image": "assets/images/milk_tea.png",
    },
    {
      "title": "Black Tea",
      "description1": "Creamer could be replaced",
      "description2": "by fresh milk",
      "image": "assets/images/black_tea.png",
    },
    {
      "title": "Lemon Tea",
      "description1": "Creamer could be replaced",
      "description2": "by fresh milk",
      "image": "assets/images/lemon_tea.png",
    },
    {
      "title": "Green Tea",
      "description1": "Creamer could be replaced",
      "description2": "by fresh milk",
      "image": "assets/images/green_tea.png",
    },
  ];

  static List<Map<String, String>> newsItems = [
    {
      "title": "Collecting 8 points for\ndiscount",
      "description":
          "There are many variations of passages of\nLorem Ipsum available.",
      "image": "assets/images/news1.png",
      "datepublished": dateToday,
    },
    {
      "title": "Collecting 8 points for\ndiscount",
      "description":
          "There are many variations of passages of\nLorem Ipsum available.",
      "image": "assets/images/news2.png",
      "datepublished": dateToday,
    },
    {
      "title": "Collecting 8 points for\ndiscount",
      "description":
          "There are many variations of passages of\nLorem Ipsum available.",
      "image": "assets/images/news3.png",
      "datepublished": dateToday,
    },
  ];
}
