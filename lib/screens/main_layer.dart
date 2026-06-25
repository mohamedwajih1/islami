import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/common/common_decorations.dart';

class MainLayer extends StatefulWidget {
  const MainLayer({super.key});

  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  List<Widget> taps = [
    Container(color: const Color.fromARGB(255, 255, 255, 255)),
    Container(color: const Color.fromARGB(255, 65, 255, 7)),
    Container(color: const Color.fromARGB(255, 7, 205, 255)),
    Container(color: const Color.fromARGB(255, 255, 7, 127)),
    Container(color: const Color.fromARGB(255, 255, 61, 7)),
  ];
  int currantTap = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: taps[currantTap],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currantTap,
        onTap: (value) {
          setState(() {
            currantTap = value;
          });
          print('==>$value');
        },
        items: [
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: currantTap == 0
                  ? CommonDecorations.sharedNavIconDecor
                  : null,

              child: SvgPicture.asset(
                AppConsts.quraanIc,
                color: currantTap == 0 ? AppColors.white : null,
              ),
            ),
            label: "quraan",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: currantTap == 1
                  ? CommonDecorations.sharedNavIconDecor
                  : null,

              child: SvgPicture.asset(
                AppConsts.HadithIc,
                color: currantTap == 1 ? AppColors.white : null,
              ),
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: currantTap == 2
                  ? CommonDecorations.sharedNavIconDecor
                  : null,

              child: SvgPicture.asset(
                AppConsts.sebhaIc,
                color: currantTap == 2 ? AppColors.white : null,
              ),
            ),
            label: "sebha",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: currantTap == 3
                  ? CommonDecorations.sharedNavIconDecor
                  : null,

              child: SvgPicture.asset(
                AppConsts.radioIc,
                color: currantTap == 3 ? AppColors.white : null,
              ),
            ),
            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: currantTap == 4 ? Color(0x60202020) : null,
                borderRadius: BorderRadius.circular(66),
              ),

              child: SvgPicture.asset(
                AppConsts.timeIc,
                color: currantTap == 4 ? AppColors.white : null,
              ),
            ),
            label: "Time",
          ),
        ],
      ),
    );
  }
}
