class Menu {
  int menu_id;
  int shop_id;
  String name;
  double price;
  String description;
  String img;

  Menu({
    required this.menu_id,
    required this.shop_id,
    required this.name,
    required this.price,
    required this.description,
    required this.img
  });

  factory Menu.fromJSON(Map<dynamic,dynamic> json){
    return Menu(
      menu_id: json['menu_id'], 
      shop_id: json['shop_id'], 
      name: json['name'], 
      price: (json['price'] ?? 0).toDouble(),
      description: json['description'], 
      img: json['image']
    );
  }
}
