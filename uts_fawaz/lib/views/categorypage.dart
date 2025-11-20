import 'package:flutter/material.dart';

class CategoryPage extends StatelessWidget {
  // Hapus required parameters, karena ini halaman lengkap
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Data kategori (bisa diambil dari controller atau API)
    final List<Map<String, String>> categories = [
      {'image': 'assets/images/Burger.jpg', 'title': 'Burger'},
      {'image': 'assets/images/Pizza_Cheese.jpg', 'title': 'Pizza'},
      {'image': 'assets/images/fried_chicken.jpg', 'title': 'Chicken'},
      // Tambahkan lebih banyak sesuai kebutuhan
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        backgroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 kolom
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return CategoryItem(
              // Gunakan widget terpisah untuk item
              image: category['image']!,
              title: category['title']!,
            );
          },
        ),
      ),
    );
  }
}

// Widget terpisah untuk item kategori (dari kode asli Anda)
class CategoryItem extends StatelessWidget {
  final String image;
  final String title;

  const CategoryItem({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Image.asset(image, width: 40, height: 40, fit: BoxFit.contain),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(color: Colors.white, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
