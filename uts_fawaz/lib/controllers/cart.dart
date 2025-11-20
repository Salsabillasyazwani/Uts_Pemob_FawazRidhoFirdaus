import 'package:get/get.dart';
import '../model/foodmodel.dart';

class CartController extends GetxController {
  var cart = <Food>[].obs;

  void addToCart(Food food) {
    cart.add(food);
  }

  void removeFromCart(Food food) {
    cart.remove(food);
  }

  double get totalPrice {
    return cart.fold(0, (sum, item) => sum + item.price);
  }
}
