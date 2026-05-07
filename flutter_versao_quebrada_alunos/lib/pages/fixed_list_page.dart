import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FixedListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OTIMIZADO — ListView.builder')),
      body: ListView.builder(
        itemCount: 200,
        itemBuilder: (context, i) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CachedNetworkImage(
                  imageUrl: 'https://picsum.photos/id/$i/400/300',
                  placeholder: (context, url) => const CircularProgressIndicator(),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
                const SizedBox(height: 12),
                Text('Item $i'),
              ],
            ),
          );
        },
      ),
    );
  }
}