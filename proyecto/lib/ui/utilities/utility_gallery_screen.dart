import 'package:flutter/material.dart';

class UtilityGalleryScreen extends StatelessWidget {
  const UtilityGalleryScreen({super.key});

  final _images = const [
    'assets/images/image1.jpg',
    'assets/images/image2.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Galería Local')),
      body: GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemCount: _images.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () => showDialog(context: context, builder: (_) => AlertDialog(content: Image.asset(_images[index]))),
            child: Image.asset(_images[index], fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const Icon(Icons.error),
            ),
          );
        },
      ),
    );
  }
}
