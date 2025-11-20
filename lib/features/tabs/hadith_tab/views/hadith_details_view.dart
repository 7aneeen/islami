import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/features/tabs/hadith_tab/models/hadith_model.dart';

class HadithDetailsView extends StatefulWidget {
  HadithDetailsView({super.key});
  static const String route = "hadith_details";

  @override
  State<HadithDetailsView> createState() => _HadithDetailsViewState();
}

class _HadithDetailsViewState extends State<HadithDetailsView> {
  List<String> hadith = [];

  @override
  Widget build(BuildContext context) {
    HadithModel model =
        ModalRoute.of(context)!.settings.arguments as HadithModel;
    getHadith('assets/files/Hadeeth/h${model.index + 1}.txt');

    return Scaffold(
      resizeToAvoidBottomInset: false, // 👈 أهم حاجة
      backgroundColor: AppColors.secondaryColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back_rounded, color: AppColors.primaryColor),
        ),
        title: Text(
          "Hadith ${model.index + 1}",
          style: TextStyle(
            color: AppColors.primaryColor,
            fontSize: 20.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.secondaryColor,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/detail_bg.png", fit: BoxFit.fill),
          ),
          Positioned.fill(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      model.title,
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    // SizedBox(height: 30.h,),
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                        vertical: 30.h,
                      ),
                      child: Wrap(
                        textDirection: TextDirection.rtl,
                        alignment: WrapAlignment.center,
                        // spacing: 0,   // مسافة أفقية
                        runSpacing: 12.h, // مسافة رأسية
                        children: List.generate(
                          hadith.length,
                          (index) => Text(
                            "${hadith[index]}",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.primaryColor,
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  getHadith(String path) async {
    String content = await rootBundle.loadString(path);
    List<String> lines = content.split("\n");
    hadith = lines;
    hadith.removeAt(0);
    setState(() {});
  }
}
