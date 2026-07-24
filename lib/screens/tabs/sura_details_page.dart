import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/theme/appcolors.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/suras_model.dart';
import 'package:islami/screens/tabs/quraan_tab.dart';
import 'package:islami/common/common_decorations.dart';

class SuraDetailsPage extends StatefulWidget {
  final SurasModel suraShowDT;
  const SuraDetailsPage({super.key, required this.suraShowDT});

  @override
  State<SuraDetailsPage> createState() => _SuraDetailsPageState();
}

class _SuraDetailsPageState extends State<SuraDetailsPage> {
  String suraDT = '';
  @override
  void initState() {
    super.initState();
    getSura(widget.suraShowDT.index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pushReplacementNamed('/mainlayer');
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text(
          widget.suraShowDT.suraEnglishName,
          style: CommonDecorations.bordingTextDecorations.copyWith(
            fontSize: 20,
          ),
        ),
        iconTheme: IconThemeData(color: AppColors.gold),
      ),
      body: Stack(
        fit: StackFit.expand,
        alignment: Alignment.topCenter,
        children: [
          Image.asset(
            AppConsts.suraDetailsBackgroundDecoration,
            fit: BoxFit.fill,
            width: double.infinity,
            height: double.infinity,
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 30,
              left: 20,
              right: 20,
              bottom: 130,
            ),
            child: Column(
              spacing: 30,
              children: [
                Text(
                  widget.suraShowDT.suraArabicName,
                  textAlign: TextAlign.center,
                  style: CommonDecorations.bordingTextDecorations.copyWith(
                    fontSize: 35,
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    child: Text(
                      suraDT,
                      textAlign: TextAlign.center,
                      style: CommonDecorations.bordingTextDecorations.copyWith(
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> getSura(int index) async {
    String res = await rootBundle.loadString('assets/Suras/${index + 1}.txt');
    setState(() {
      suraDT = res;
    });
  }
}
