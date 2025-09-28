class IcecreamData {
  List<Icecream> icecreams;

  IcecreamData({
    required this.icecreams,
  });

}

class Icecream {
  String flavor;
  String description;
  List<String> toppings;
  int price;
  String image;
  List<String> ingredients;

  Icecream({
    required this.flavor,
    required this.description,
    required this.toppings,
    required this.price,
    required this.image,
    required this.ingredients,
  });

}


