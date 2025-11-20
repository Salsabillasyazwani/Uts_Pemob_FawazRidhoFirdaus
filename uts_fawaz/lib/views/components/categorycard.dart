import 'package:flutter/material.dart';

class CategoryCard extends StatelessWidget {
  final String image;  // <-- ganti jadi String image
  final String title;

  const CategoryCard({
    super.key,
    required this.image,
    required this.title,
  });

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
          // GAMBAR CATEGORY (Burger, Pizza, dll)
          Image.asset(
            image,
            width: 40,
            height: 40,
            fit: BoxFit.contain,
          ),

          const SizedBox(height: 8),

          // TEXT
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
     ),
);
}
}
