import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/features/tabs/hadith_tab/models/hadith_model.dart';
import 'package:islami/features/tabs/hadith_tab/views/widgets/hadith_carsoul_slider.dart';

class HadithTabView extends StatefulWidget {
  const HadithTabView({super.key});

  @override
  State<HadithTabView> createState() => _HadithTabViewState();
}

class _HadithTabViewState extends State<HadithTabView> {

    @override
  void initState() {
    loadHadeth();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return HadithCarsoulSlider();
  }

    loadHadeth() async {
    for (int i = 1; i <= 50; i++) {
      String content =
          await rootBundle.loadString('assets/files/Hadeeth/h$i.txt');
      List<String> lines = content.split('\n');
      String title = lines[0];
      lines.removeAt(0);
      HadithModel.hadethList.add(HadithModel(content: lines, title: title,index: i));
    }

    setState(() {});
  }
}