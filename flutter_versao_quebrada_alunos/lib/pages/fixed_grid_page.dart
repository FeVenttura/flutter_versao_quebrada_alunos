import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class FixedGridPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('OTIMIZADO — GridView.builder')),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemCount: 200,
        itemBuilder: (context, i) {
          return Container(
            margin: const EdgeInsets.all(8),
            color: Colors.blue[50], // Tema mais limpo e leve
            child: Column(
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    imageUrl: 'https://picsum.photos/id/${i + 200}/200/200',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(),
                    ),
                    errorWidget: (context, url, error) => const Icon(Icons.error),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Item $i'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}