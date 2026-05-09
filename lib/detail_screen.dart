import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String name;
  const DetailScreen({super.key,
  required this.name});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child:
          Text('Hola, $name'),
      ),
    );
  }
}
