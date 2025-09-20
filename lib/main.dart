import 'package:flutter/material.dart';

import 'home_page.dart';

void main() {
  runApp(const CountryListApp());
}

class CountryListApp extends StatelessWidget {
  const CountryListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

