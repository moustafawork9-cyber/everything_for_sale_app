import 'package:everything_for_sale_app/model/CarModel.dart';
import 'package:flutter/material.dart';

class Cart with ChangeNotifier {
  List selectedproducts = [];
int price = 0;

  add(Item product) {
    selectedproducts.add(product);
    price += int.parse(product.price.substring(1));
    notifyListeners();
  }

  delete(Item product) {
    selectedproducts.remove(product);
    price -= int.parse(product.price.substring(1));
    notifyListeners();
  } 
}
