import './menu.dart';
class Shop {
  int shop_id;
  String shop_name;
  String food_type;
  String area;
  String address;
  String price_range;
  double rating;
  String photo;
  List<Menu> menus;

  Shop({
    required this.shop_id,
    required this.shop_name,
    required this.food_type,
    required this.area,
    required this.address,
    required this.price_range,
    required this.rating,
    required this.photo,
    required this.menus
  });

  factory Shop.fromJSON (Map<dynamic, dynamic> json){
    return Shop(
      shop_id : json['id'],
      shop_name: json['shop_name'], 
      food_type: json['food_type'], 
      address: json['address'],
      area: json['area'], 
      price_range: json['price_range'],
      rating: (json['rating'] ?? 0).toDouble(),
      photo: json['photo'], 
      menus: (json['menus']!= null )? (json['menus'] as List).map((m)=>  Menu.fromJSON(m)).toList(): []
    );
  }
}


