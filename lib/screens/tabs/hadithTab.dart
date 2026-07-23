import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/hadeeth_model.dart';
import 'package:islami/common/common_decorations.dart';
import 'package:islami/widgets/mainLayersSharedDesign.dart';

class Hadithtab extends StatefulWidget {
  const Hadithtab({super.key});

  @override
  State<Hadithtab> createState() => _HadithtabState();
}

class _HadithtabState extends State<Hadithtab> {
  int currant = 0;
  List<String> readyAhadeeth = [];
  List<String> readyheaders = [];
  List<String> readycontent = [];
  PageController controller = PageController(viewportFraction: .8);
  @override
  void initState() {
    super.initState();
    loadData();
  }

  List<String> headers() {
    List<String> headers = [];
    for (int i = 0; i < readyAhadeeth.length; i++) {
      String temp = readyAhadeeth[i].split('\n').first;
      headers.add(temp);
    }
    return headers;
  }

  List<String> content() {
    List<String> content = [];
    for (int i = 0; i < readyAhadeeth.length; i++) {
      List<String> lines = readyAhadeeth[i].split('\n');
      lines.removeAt(0);
      String temp = lines.join('\n');
      content.add(temp);
    }
    return content;
  }

  Future<void> loadData() async {
    HadeethModel getAhadeeth = HadeethModel();

    readyAhadeeth = await getAhadeeth.loadAhadeeth();
    readyheaders = headers();
    readycontent = content();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    if (readyAhadeeth.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    return Mainlayersshareddesign(
      backgroundImagePath: AppConsts.HadithTabImage,
      child: PageView.builder(
        itemCount: readyAhadeeth.length,

        onPageChanged: (value) {
          currant = value;
          setState(() {});
          // print(currant);
        },
        controller: controller,
        itemBuilder: (context, index) => Padding(
          padding: const EdgeInsets.only(bottom: 20),
          child: AnimatedScale(
            duration: const Duration(milliseconds: 300),
            scale: currant == index ? 1.0 : 0.9,
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  Image.asset(
                    AppConsts.hadithBackgroundDecoration,
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.fill,
                  ),
                  Column(
                    spacing: 15,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 40),
                        child: Text(
                          readyheaders[index],
                          textAlign: TextAlign.center,
                          style: CommonDecorations.bordingTextDecorations
                              .copyWith(color: AppColors.black, fontSize: 24),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            top: 0,
                            bottom: 75,
                            left: 30,
                            right: 30,
                          ),
                          child: SingleChildScrollView(
                            child: readyAhadeeth.isEmpty
                                ? Center(child: CircularProgressIndicator())
                                : Text(
                                    readycontent[index],
                                    textAlign: TextAlign.center,
                                    style: CommonDecorations
                                        .bordingTextDecorations
                                        .copyWith(
                                          color: AppColors.black,
                                          fontSize: 20,
                                        ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
