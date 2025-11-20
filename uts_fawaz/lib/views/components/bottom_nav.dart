import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/nav_bar.dart';
import '../homepage.dart';
import '../categorypage.dart';
import '../cartpage.dart';
import '../profilepage.dart';

class BottomNav extends StatelessWidget {
  BottomNav({super.key});

  final NavController nav = Get.put(NavController());

  final List pages = [HomePage(), CategoryPage(), CartPage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: pages[nav.currentIndex.value],
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          currentIndex: nav.currentIndex.value,
          onTap: nav.changePage,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.category), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: ""),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
          ],
        ),
      ),
    );
  }
}
