import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/common/common_decorations.dart';

class NavbarIcon extends StatelessWidget {
  NavbarIcon({super.key, required this.icPath, required this.isSelected});
  String icPath;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: isSelected == true
          ? CommonDecorations.sharedNavIconDecor
          : null,

      child: SvgPicture.asset(
        icPath,
        color: isSelected == true ? AppColors.white : null,
      ),
    );
  }
}
