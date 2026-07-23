import 'package:flutter/services.dart';

class HadeethModel {
  
static List<String> ahadeeth = [];
  Future<List<String>> loadAhadeeth() async {
   
      ahadeeth.clear();

    for (int i = 1; i <= 50; i++) {
      String res = await rootBundle.loadString('assets/Hadeeth/h$i.txt');
      ahadeeth.add(res);
    }

    return ahadeeth;
  }

  

}

