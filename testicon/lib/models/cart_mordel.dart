import 'package:testicon/models/product_model.dart';

class CartMordel {
  ProductModel p;
  int qty;
  CartMordel({
    required this.p,
    this.qty = 1
  });

  double calSubtotal(){
    return p.price * qty;
  }
}
