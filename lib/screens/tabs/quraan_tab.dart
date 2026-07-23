import 'package:flutter/material.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/suras_model.dart';
import 'package:islami/widgets/suras_list_view.dart';
import 'package:islami/widgets/most_recent_view.dart';
import 'package:islami/widgets/custom_text_filed.dart';
import 'package:islami/widgets/mainLayersSharedDesign.dart';
import 'package:shared_preferences/shared_preferences.dart';

class QuraanTab extends StatefulWidget {
  const QuraanTab({super.key});

  @override
  State<QuraanTab> createState() => _QuraanTabState();
}

class _QuraanTabState extends State<QuraanTab> {
  TextEditingController controller = TextEditingController();
  List<SurasModel> mostRecentList = [];
  @override
  void initState() {
    controller.addListener(() {
      // if (controller.text.length >= 3) {
      //   setState(() {});
      // }
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    loadMostRecent();
    return Mainlayersshareddesign(
      backgroundImagePath: AppConsts.quraanTabImage,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ////////////////////////////
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomTextFiledWidget(controller: controller),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  MostRecentView(recentlyList: mostRecentList),
                  SizedBox(height: 10),
                  SurasListView(searshText: controller.text),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  loadMostRecent() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> data = prefs.getStringList(AppConsts.mostRecentKey) ?? [];
    print('==#>$data');
    List<SurasModel> ready = data
        .map((e) => SurasModel.suraList[int.parse(e)])
        .toList();
    setState(() {
      mostRecentList = ready;
    });
  }
}
