import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/cart.dart';

class CartPage extends StatelessWidget {
  CartPage({super.key});

  final cart = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text("My Cart")),
      body: Obx(
        () => ListView(
          children: cart.cart
              .map(
                (food) => ListTile(
                  leading: Image.asset(food.image),
                  title: Text(food.name),
                  trailing: Text("\$${food.price}"),
                ),
              )
              .toList(),
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          color: Colors.black,
          padding: EdgeInsets.all(20),
          child: Text(
            "Total: \$${cart.totalPrice}",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
