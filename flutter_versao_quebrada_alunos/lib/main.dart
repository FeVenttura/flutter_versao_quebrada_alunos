import 'package:flutter/material.dart';
import 'pages/fixed_list_page.dart';
import 'pages/fixed_grid_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        textTheme: const TextTheme(bodyMedium: TextStyle(fontSize: 16)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('VERSÃO OTIMIZADA 🚀')),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Lista OTIMIZADA (ListView.builder)'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FixedListPage()),
            ),
          ),
          ListTile(
            title: const Text('Grid OTIMIZADO (GridView.builder)'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => FixedGridPage()),
            ),
          ),
        ],
      ),
    );
  }
}