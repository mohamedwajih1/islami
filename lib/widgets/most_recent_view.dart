import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/suras_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecentView extends StatelessWidget {
  MostRecentView({super.key, required this.recentlyList});
  List<SurasModel> recentlyList;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,
        children: [
          Text(
            'Most Recently',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
              fontFamily: AppConsts.fontFamily,
            ),
          ),
          SizedBox(
            height: 150,
            child: ListView.builder(
              itemCount: recentlyList.length,

              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                SurasModel currantSura = recentlyList[index];
                return SizedBox(
                  width: 283,
                  child: InkWell(
                    onTap: () {
                      cashMostRecent(recentlyList[index].index);

                      Navigator.of(
                        context,
                      ).pushNamed('/SuraDetailsPage', arguments: currantSura);
                    },
                    child: Card(
                      color: AppColors.gold,
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 17, top: 12),
                            child: Column(
                              spacing: 8,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  recentlyList[index].suraEnglishName,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  recentlyList[index].suraArabicName,
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,

                                    fontFamily: AppConsts.fontFamily,
                                  ),
                                ),

                                Text(
                                  '${recentlyList[index].ayatNumber} verses',
                                  style: TextStyle(
                                    color: AppColors.black,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,

                                    fontFamily: AppConsts.fontFamily,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Expanded(
                            child: Image.asset(
                              AppConsts.recentViewImage,
                              fit: BoxFit.fill,
                              width: 100,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> cashMostRecent(int index) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> data = prefs.getStringList(AppConsts.mostRecentKey) ?? [];
    if (data.contains(index.toString())) {
      data.remove(index.toString());
    }
    data.insert(0, index.toString());
    if (data.length > 10) {
      data.removeLast();
    }

    prefs.setStringList(AppConsts.mostRecentKey, data);
  }
}
