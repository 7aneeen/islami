import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/features/tabs/quran_tab/models/quran_model.dart';

class QuranDetailsView extends StatefulWidget {
  const QuranDetailsView({super.key});
  static const String route = "quran_details";

  @override
  State<QuranDetailsView> createState() => _QuranDetailsViewState();
}

class _QuranDetailsViewState extends State<QuranDetailsView> {
  
  List<String> sura = [];

  @override
  Widget build(BuildContext context) {
    SuraDetailsModel model =
        ModalRoute.of(context)!.settings.arguments as SuraDetailsModel;
    getSura('assets/files/Suras/${model.verses + 1}.txt');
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
        title: Text(model.englishName, style: TextStyle(color: AppColors.primaryColor,fontSize: 20.sp,fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: AppColors.secondaryColor,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/detail_bg.png",
            fit: BoxFit.fill,
            )),
            Positioned.fill(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 20.h),
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Text(model.arabicName,style: TextStyle(color: AppColors.primaryColor,fontSize: 24.sp,fontWeight: FontWeight.bold),),
                      // SizedBox(height: 30.h,),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w,vertical: 30.h),
                        child: Wrap(
                          
                          textDirection: TextDirection.rtl,
                          alignment: WrapAlignment.center,
                          // spacing: 0,   // مسافة أفقية
                          runSpacing: 12.h, // مسافة رأسية
                          children: List.generate(
                            sura.length,
                            (index) => Text(
                              "[${index + 1}] ${sura[index]}",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontSize: 20.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                  
              ),
            )
        ],
      ),
    );
  }

  getSura(String path) async {
    String content = await rootBundle.loadString(path);
    List<String> lines = content.split("\n");
    sura = lines;
    setState(() {});
  }
}
