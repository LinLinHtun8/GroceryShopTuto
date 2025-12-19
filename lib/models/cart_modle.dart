import 'package:flutter/material.dart';


class Cart extends ChangeNotifier{

  //list of items on sale
  final List<dynamic> _shopItems = [
    ["Avocado", "4.00", "lib/images/avocado.png", Colors.green],
    ["Banana", "2.00", "lib/images/banana.png", Colors.yellow],
    ["Chicken", "8.00", "lib/images/chicken.png", Colors.brown],
    ["Water"," 1.00", "lib/images/water.png", Colors.blue],
  ];
  List _cartItems = [];


  get shopItems => _shopItems;
  get cartItems => _cartItems;


  //add items to cart
  String addItem(index){
    _cartItems.add(_shopItems[index]);
    notifyListeners();
    return _shopItems[index][0];
  }


  //remove to the cart
  String removeItem(index){
    var delItem = _cartItems[index];
    _cartItems.removeAt(index);
    notifyListeners();
    return delItem[0];
  }

  //calculate the total
  String calculateTotal(){
    double price = 0;
    for(int i =0; i<_cartItems.length;i++){
      price +=double.parse(_cartItems[i][1]);
    }
    return price.toStringAsFixed(2);
  }
}