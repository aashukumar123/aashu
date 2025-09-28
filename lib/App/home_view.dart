// import 'package:aashu/calculator/views/calculator_view.dart';
import 'package:aashu/icecream/icecream_view.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      
        body: SafeArea( 
          child: IcecreamView(),
        )
      );
  }
}