import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';

class CommonDecorations {
  static const BoxDecoration sharedNavIconDecor = BoxDecoration(
    color: Color(0x60202020),
    borderRadius: BorderRadius.all(Radius.circular(66)),
  );

  static const TextStyle bordingTextDecorations = TextStyle(
    color:AppColors.gold,
    fontWeight: FontWeight.bold,
    fontSize: 24,
    fontFamily: AppConsts.fontFamily
  );
}
