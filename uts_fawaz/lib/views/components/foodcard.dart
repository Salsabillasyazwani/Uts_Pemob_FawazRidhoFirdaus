import 'package:flutter/material.dart';
import '../../model/foodmodel.dart';
import '../../controllers/cart.dart';
import 'package:get/get.dart';

class FoodCard extends StatelessWidget {
  final Food food;

  FoodCard({super.key, required this.food});

  final cart = Get.put(CartController());

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.asset(
              food.image,
              width: double.infinity,
              height: 110,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 5),
                Text(
                  "\$${food.price}",
                  style: TextStyle(color: Colors.orange, fontSize: 14),
                ),
                SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {
                    cart.addToCart(food);
                  },
                  child: Text("Add to cart"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
