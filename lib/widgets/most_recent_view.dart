import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/suras_model.dart';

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
              itemBuilder: (context, index) => SizedBox(
                width: 283,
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
                              recentlyList[index].ayatNumber,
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
            ),
          ),
        ],
      ),
    );
  }
}
