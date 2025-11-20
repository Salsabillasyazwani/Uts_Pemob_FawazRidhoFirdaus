import 'package:flutter/material.dart';
import '../dummy/food.dart';
import 'components/foodcard.dart';
import 'components/categorycard.dart';
import 'components/banner_slider.dart';
import '../dummy/banner_dummy.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),

            // 🔎 SEARCH BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: TextField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search your food",
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const Icon(Icons.filter_list, color: Colors.grey),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 👋 GREETING TEXT
            const Text(
              "Hello Abdielanim",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const Text(
              "What meal do you want?",
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),

            const SizedBox(height: 20),

            // 📢 SLIDER (BANNER)
            BannerSlider(images: bannerList),

            const SizedBox(height: 25),

            // CATEGORY TITLE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Categories",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text("See more", style: TextStyle(color: Colors.orange)),
              ],
            ),

            const SizedBox(height: 15),

            // CATEGORY SECTION (PAKAI GAMBAR)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                CategoryCard(
                  image: "assets/images/Burger.jpg",
                  title: "Burger",
                ),
                CategoryCard(
                  image: "assets/images/Pizza_Cheese.jpg",
                  title: "Pizza",
                ),
                CategoryCard(
                  image: "assets/images/fried_chicken.jpg",
                  title: "Chicken",
                ),
                CategoryCard(
                  image: "assets/images/Shusi_Roll.jpg",
                  title: "Shusi",
                ),
              ],
            ),

            const SizedBox(height: 25),

            // POPULAR FOOD TITLE
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Popular Meals",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text("See more", style: TextStyle(color: Colors.orange)),
              ],
            ),

            const SizedBox(height: 15),

            // POPULAR FOOD LIST
            SizedBox(
              height: 230,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: foodList.length,
                itemBuilder: (context, index) {
                  return FoodCard(food: foodList[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
