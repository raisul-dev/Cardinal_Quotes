import 'package:cardinal_quotes/themes/theme.dart';
import 'package:flutter/material.dart';

class Soulpage extends StatelessWidget {
  const Soulpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('soul page',style: TextStyle(
          color:secondaryColor
        ),),
      ),
    );
  }
}