import 'package:flutter/material.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islami/common/appconsts.dart';

class SurasListView extends StatelessWidget {
  const SurasListView({super.key});

  @override
  Widget build(BuildContext context) {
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
          separatorBuilder: (context, index) => Divider(endIndent: 65,indent: 65 ,),
          padding: EdgeInsets.zero,
          itemCount: 10,
          itemBuilder: (context, index) => ListTile(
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
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            tileColor: Colors.white,
            trailing: Text(
              'data',
              style: TextStyle(
                color: Colors.white,
                fontFamily: AppConsts.fontFamily,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            textColor: AppColors.white,
            title: Text(
              'data',
              style: TextStyle(
                color: Colors.white,
                fontFamily: AppConsts.fontFamily,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            subtitle: Text(
              'data',
              style: TextStyle(
                color: Colors.white,
                fontFamily: AppConsts.fontFamily,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
