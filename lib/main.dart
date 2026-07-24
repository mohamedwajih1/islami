import 'package:flutter/material.dart';
import 'package:islami/theme/app_theme.dart';
import 'package:islami/common/appconsts.dart';
import 'package:islami/models/suras_model.dart';
import 'package:islami/screens/main_layer.dart';
import 'package:islami/screens/tabs/quraan_tab.dart';
import 'package:islami/screens/tabs/sura_details_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:islami/screens/onboarding/onbording_screen.dart';
// main.dart
// main.dart

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool isFirstScreen=await _checkFirstScreen();
  runApp( MyApp(isFirstScreen: isFirstScreen,));
}
Future <bool> _checkFirstScreen() async {
SharedPreferences preferences= await SharedPreferences.getInstance();
return preferences.getBool(AppConsts.checkOnBoarding)?? true;
}
class MyApp extends StatelessWidget {
  final bool isFirstScreen;
  const MyApp({super.key, required this.isFirstScreen});

  //! This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'islami',
      initialRoute:isFirstScreen? '/OnbordingScreen':'/mainlayer',
      routes: {

        '/mainlayer': (context) => MainLayer(),
        '/OnbordingScreen': (context) => OnbordingScreen(),
        '/SuraDetailsPage': (ctx) => SuraDetailsPage(suraShowDT: ModalRoute.of(ctx)!.settings.arguments as SurasModel,),
      },

      debugShowCheckedModeBanner: false,
      theme: AppTheme.appTheme,
    );
  }
}
