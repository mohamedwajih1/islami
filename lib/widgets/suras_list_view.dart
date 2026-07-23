import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/suras_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
// widgets/suras_list_view.dart

class SurasListView extends StatefulWidget {
  SurasListView({super.key, required this.searshText});
  String searshText;

  @override
  State<SurasListView> createState() => _SurasListViewState();
}

class _SurasListViewState extends State<SurasListView> {
  // SurasModel surasModel;

  @override
  Widget build(BuildContext context) {
    List<SurasModel> surass = [];
    for (int i = 0; i < SurasModel.suraList.length; i++) {
      if (SurasModel.suraList[i].suraArabicName.contains(widget.searshText) ||
          SurasModel.suraList[i].suraEnglishName.contains(widget.searshText)) {
        surass.add(SurasModel.suraList[i]);
        setState(() {});
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20),
          child: Text(
            'Suras List',
            style: TextStyle(
              color: Colors.white,
              fontFamily: AppConsts.fontFamily,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          separatorBuilder: (context, index) =>
              Divider(endIndent: 65, indent: 65),
          padding: EdgeInsets.zero,
          itemCount: surass.length,
          itemBuilder: (context, index) {
            SurasModel currantSura = surass[index];
            return ListTile(
              onTap: () async {
                cashMostRecent(surass[index].index);
                Navigator.of(
                  context,
                ).pushNamed('/SuraDetailsPage', arguments: currantSura);
              },
              iconColor: AppColors.white,
              leading: Stack(
                alignment: Alignment.center,
                children: [
                  SvgPicture.asset(AppConsts.suraIcon),
                  Text(
                    (index + 1).toString(),
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: AppConsts.fontFamily,
                      fontSize: 13,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              tileColor: Colors.white,
              trailing: Text(
                surass[index].suraArabicName,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: AppConsts.fontFamily,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              textColor: AppColors.white,
              title: Text(
                surass[index].suraEnglishName,
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: AppConsts.fontFamily,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${SurasModel.suraList[index].ayatNumber} Verses',
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: AppConsts.fontFamily,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> cashMostRecent(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> data = prefs.getStringList(AppConsts.mostRecentKey) ?? [];
    if (data.contains(index.toString())) {
      data.remove(index.toString());
    }
    data.insert(0, index.toString());
    if (data.length >= 10) {
      data.removeLast();
    }

    prefs.setStringList(AppConsts.mostRecentKey, data);
  }
}
