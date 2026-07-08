import 'package:flutter/material.dart';
import 'package:islami/common/appconsts.dart';

class TabsIslamiHeader extends StatelessWidget {
  const TabsIslamiHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30, right: 64, left: 64, bottom: 20),
      child: Image.asset(AppConsts.commonHeader, width: 299, height: 141),
    );
  }
}
