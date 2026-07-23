import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';

class CustomTextFiledWidget extends StatelessWidget {
   CustomTextFiledWidget({super.key,required this .controller});
  TextEditingController controller;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller:  controller,
      cursorColor: AppColors.gold,

      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 16,
      ),
      decoration: InputDecoration(
        prefixIcon: SvgPicture.asset(
          AppConsts.quraanIc,
          color: AppColors.gold,
          width: 28,
          height: 28,
          fit: BoxFit.scaleDown,
        ),
        hintText: 'Sura Name',
        hintStyle: TextStyle(
          color: const Color.fromARGB(194, 255, 255, 255),
          fontSize: 16,
          fontWeight: FontWeight.normal,
        ),
        fillColor: Color(0x70202020),
        filled: true,
        enabled: true,

        border: _getBorder(),
        enabledBorder: _getBorder(),
        focusedBorder: _getBorder(),
      ),
    );
  }
}

OutlineInputBorder _getBorder() {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide(color: AppColors.gold),
  );
}
