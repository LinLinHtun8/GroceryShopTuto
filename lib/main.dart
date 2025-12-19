import 'package:flutter/material.dart';
import 'package:goge_ytb_pj/models/cart_modle.dart';
import 'package:provider/provider.dart';

import 'IntroPage.dart';

void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create:  (context)=> Cart(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: IntroPage(),
      ),
    );
  }
}


