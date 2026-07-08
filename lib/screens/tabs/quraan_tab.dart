import 'package:flutter/material.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/widgets/suras_list_view.dart';
import 'package:islami/widgets/most_recent_view.dart';
import 'package:islami/widgets/custom_text_filed.dart';
import 'package:islami/widgets/tabs_islami_header.dart';

class QuraanTab extends StatelessWidget {
  const QuraanTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppConsts.quraanTabImage),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Color.fromARGB(255, 32, 32, 32),
              Color.fromARGB(178, 32, 32, 32),
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TabsIslamiHeader(),
            ////////////////////////////
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: CustomTextFiledWidget(),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    MostRecentView()
                    ,SizedBox(height: 10,)
                    ,SurasListView(),
                  ],
                ),
              ),
            )
           ],
        ),
      ),
    );
  }
}
