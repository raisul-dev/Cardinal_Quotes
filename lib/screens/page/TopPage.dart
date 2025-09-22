import 'package:cardinal_quotes/themes/theme.dart';
import 'package:flutter/material.dart';

class Toppage extends StatelessWidget {
  const Toppage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('top page',style: TextStyle(
          color:secondaryColor
        ),),
      ),
    );
  }
}