import 'package:flutter/material.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/widgets/navbar_icon.dart';
import 'package:islami/screens/tabs/hadithTab.dart';
import 'package:islami/screens/tabs/quraan_tab.dart';

class MainLayer extends StatefulWidget {
  const MainLayer({super.key});

  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  List<Widget> taps = [
    QuraanTab(),
    Hadithtab(),
    Container(color: const Color.fromARGB(255, 7, 205, 255)),
    Container(color: const Color.fromARGB(255, 255, 7, 127)),
    Container(color: const Color.fromARGB(255, 255, 61, 7)),
  ];
  int currantTap = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      body: taps[currantTap],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: currantTap,
        onTap: (index) {
          setState(() {
            currantTap = index;
          });
          // print('==>$index');
        },
        items: [
          BottomNavigationBarItem(
            icon: NavbarIcon(
              icPath: AppConsts.quraanIc,
              isSelected: currantTap == 0,
            ),
            label: "quraan",
          ),
          BottomNavigationBarItem(
            icon: NavbarIcon(
              icPath: AppConsts.HadithIc,
              isSelected: currantTap == 1,
            ),
            label: "Hadith",
          ),
          BottomNavigationBarItem(
            icon: NavbarIcon(
              icPath: AppConsts.tasbeehIc,
              isSelected: currantTap == 2,
            ),

            label: "Tasbeeh",
          ),
          BottomNavigationBarItem(
            icon: NavbarIcon(
              icPath: AppConsts.radioIc,
              isSelected: currantTap == 3,
            ),

            label: "Radio",
          ),
          BottomNavigationBarItem(
            icon: NavbarIcon(
              icPath: AppConsts.timeIc,
              isSelected: currantTap == 4,
            ),

            label: "Times",
          ),
        ],
      ),
    );
  }
}
