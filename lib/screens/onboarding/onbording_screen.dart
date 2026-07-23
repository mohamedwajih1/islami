import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/widgets/main_tabs_header.dart';
import 'package:islami/common/common_decorations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});

  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  @override
  int isActive = 0;
  PageController controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: SafeArea(
        child: Column(
          // spacing: 30,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Container(
              child: SizedBox(
                height: MediaQuery.of(context).size.height * .25,

                child: MainTabsHeader(),
              ),
            ),
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (value) {
                  isActive = value;
                  setState(() {});
                },
                children: OnbordingTab.tabs,
              ),
            ),
            Stack(
              alignment: Alignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 11,
                  children: List.generate(
                    OnbordingTab.tabs.length,
                    (index) => customAnimatedContainer(
                      current: index == isActive ? true : false,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    isActive != 0
                        ? TextButton(
                            onPressed: () {
                              controller.previousPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeIn,
                              );
                            },
                            child: Text(
                              'Back',
                              style: CommonDecorations.bordingTextDecorations
                                  .copyWith(fontSize: 16),
                            ),
                          )
                        : SizedBox(),

                    TextButton(
                      onPressed: () async {
                        if (isActive != OnbordingTab.tabs.length - 1) {
                          controller.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeIn,
                          );
                        } else {
                          await _onBordingCheck();
                          Navigator.pushReplacementNamed(context, '/mainlayer');
                        }
                      },
                      child: Text(
                        isActive != OnbordingTab.tabs.length - 1
                            ? 'Next'
                            : 'finish',
                        style: CommonDecorations.bordingTextDecorations
                            .copyWith(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onBordingCheck() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setBool(AppConsts.checkOnBoarding, false);
  }
}

Future<void> pref() async {
  SharedPreferences preferences = await SharedPreferences.getInstance();
}

class customAnimatedContainer extends StatelessWidget {
  customAnimatedContainer({super.key, required this.current});
  bool current;
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      width: current ? 17 : 7,
      height: 7,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: current ? AppColors.gold : AppColors.gray,
      ),
    );
  }
}

class OnbordingTab extends StatelessWidget {
  OnbordingTab({
    super.key,
    required this.imagePath,
    required this.title,
    this.subTitle,
  });
  String imagePath;
  String title;
  String? subTitle;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(flex: 7, child: Image.asset(imagePath, fit: BoxFit.contain)),
          Spacer(),

          Expanded(
            flex: 2,

            child: Text(title, style: CommonDecorations.bordingTextDecorations),
          ),
          // SizedBox(height: 39),
          Expanded(
            flex: 2,

            child: Text(
              subTitle ?? '',
              textAlign: TextAlign.center,
              style: CommonDecorations.bordingTextDecorations.copyWith(
                fontSize: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static List<OnbordingTab> tabs = [
    OnbordingTab(
      imagePath: onBordingImages.onbordingTab_1,
      title: OnbordingTexts.onbordingTitle1,
    ),
    OnbordingTab(
      imagePath: onBordingImages.onbordingTab_2,
      title: OnbordingTexts.onbordingTitle2,
      subTitle: OnbordingTexts.onbordingSubTitle2,
    ),
    OnbordingTab(
      imagePath: onBordingImages.onbordingTab_3,
      title: OnbordingTexts.onbordingTitle3,
      subTitle: OnbordingTexts.onbordingSubTitle3,
    ),
    OnbordingTab(
      imagePath: onBordingImages.onbordingTab_4,
      title: OnbordingTexts.onbordingTitle4,
      subTitle: OnbordingTexts.onbordingSubTitle4,
    ),
    OnbordingTab(
      imagePath: onBordingImages.onbordingTab_5,
      title: OnbordingTexts.onbordingTitle5,
      subTitle: OnbordingTexts.onbordingSubTitle5,
    ),
  ];
}
