import 'package:flutter/material.dart';
import 'package:islami/features/home/views/home_view.dart';
import 'package:islami/features/onboarding/views/onboarding_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/hadith_tab/views/hadith_details_view.dart';
import 'package:islami/features/tabs/quran_tab/views/quran_details_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
      initialRoute: HomeView.route,  
      routes: {
        OnboardingScreen.route : (context) => OnboardingScreen(),
        HomeView.route :(context) => HomeView(),
        QuranDetailsView.route :(context) => QuranDetailsView(),
        HadithDetailsView.route :(context) => HadithDetailsView(),

      },
      ),
      
    );
  }
}
