import 'package:coffee_shop/models/coffee.dart';
import 'package:material_ui/material_ui.dart';

class CoffeeShop extends ChangeNotifier {
  List<Coffee> shop=[
    Coffee(name: "Cold brew", price: "4.30", imagePath: 'assets/images/coffie1.jpg'),
    Coffee(name: "Flat white", price: "3.60", imagePath: 'assets/images/coffie2.png'),
    Coffee(name: "Iced coffee", price: "2.90", imagePath: 'assets/images/coffie3.jpg'),
    Coffee(name: "Americano", price: "3.40", imagePath: 'assets/images/coffie4.jpg')
  ];

  final List<Coffee> _userCart=[];

  List<Coffee> get coffeeShop => shop;

  List<Coffee> get userCart => _userCart;

  void addItemToCart(Coffee coffee){
    _userCart.add(coffee);
    notifyListeners();
  }

  void removeItemFromCar(Coffee coffee){
    _userCart.remove(coffee);
    notifyListeners();
  }



}
