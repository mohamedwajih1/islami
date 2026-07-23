import 'package:flutter/material.dart';
import 'package:islami/widgets/main_tabs_header.dart';

class Mainlayersshareddesign extends StatelessWidget {
  Mainlayersshareddesign({
    super.key,
    required this.backgroundImagePath,
    required this.child,
  });
  Widget child;
  String backgroundImagePath;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(backgroundImagePath),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Color.fromARGB(255, 32, 32, 32),
              Color.fromARGB(178, 32, 32, 32),
            ],
          ),
        ),

        child: Column(children: [MainTabsHeader(), Expanded(child: child)]),
      ),
    );
  }
}
