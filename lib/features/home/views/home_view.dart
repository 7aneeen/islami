import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/hadith_tab/views/hadith_tab_view.dart';
import 'package:islami/features/tabs/quran_tab/views/quran_tab_view.dart';
import 'package:islami/features/tabs/quran_tab/views/search_view.dart';
import 'package:islami/features/tabs/sebha_tab/views/sebha_tab_view.dart';

class HomeView extends StatefulWidget {
  HomeView({super.key});
  static const String route = "home";
  static bool onClicked = false;

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  String query = "";

  int selectedIndex = 0;
  List<Widget> screens = [
    QuranTabView(),
    HadithTabView(),
    SebhaTabView(),
    Container(
      child: Center(
        child: Text('radio',style: TextStyle(color: Colors.white),),
      ),
    ),
    Container(
      child: Center(
        child: Text('time',style: TextStyle(color: Colors.white),),
      ),
    ),
    
  ];
  List<String> backGrounds = [
    "assets/images/Background_home.png",
    "assets/images/hadith_bg.png",
    "assets/images/sebha_bd.png",
    "assets/images/hadith_bg.png",
    "assets/images/hadith_bg.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // 👈 أهم حاجة

      backgroundColor: Color(0xFF202020),

      bottomNavigationBar: BottomNavigationBar(
        // selectedFontSize: 12,
        currentIndex: selectedIndex,
        backgroundColor: Color(0xFFFFD482),
        selectedItemColor: Colors.white,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },

        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 65.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Color(0xFF202020).withOpacity(.6),
                borderRadius: BorderRadius.circular(66.r),
              ),
              child: Image.asset(
                "assets/icons/ic_quran.png",
                color: Colors.white,
              ),
            ),
            icon: Image.asset("assets/icons/ic_quran.png"),

            label: selectedIndex == 0 ? "Quran" : "",
          ),

          BottomNavigationBarItem(
            activeIcon: Container(
              width: 65.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: Color(0xFF202020).withOpacity(.6),
                borderRadius: BorderRadius.circular(66.r),
              ),
              child: Image.asset(
                "assets/icons/ic_hadeth.png",
                color: Colors.white,
              ),
            ),
            icon: Image.asset("assets/icons/ic_hadeth.png"),
            label: selectedIndex == 1 ? "Hadith" : "",
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 65.w,
              height: 40.h,
              padding: EdgeInsets.all(5.r),
              decoration: BoxDecoration(
                color: Color(0xFF202020).withOpacity(.6),
                borderRadius: BorderRadius.circular(66.r),
              ),
              child: Image.asset(
                "assets/icons/ic_sebha.png",
                color: Colors.white,
              ),
            ),
            icon: Image.asset("assets/icons/ic_sebha.png"),
            label: selectedIndex == 2 ? "Sebha" : "",
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 65.w,
              height: 40.h,
              padding: EdgeInsets.all(5.r),
              decoration: BoxDecoration(
                color: Color(0xFF202020).withOpacity(.6),
                borderRadius: BorderRadius.circular(66.r),
              ),
              child: Image.asset(
                "assets/icons/ic_radio.png",
                color: Colors.white,
              ),
            ),
            icon: Image.asset("assets/icons/ic_radio.png"),
            label: selectedIndex == 3 ? "Radio" : "",
          ),
          BottomNavigationBarItem(
            activeIcon: Container(
              width: 65.w,
              height: 40.h,
              padding: EdgeInsets.all(5.r),
              decoration: BoxDecoration(
                color: Color(0xFF202020).withOpacity(.6),
                borderRadius: BorderRadius.circular(66.r),
              ),
              child: Image.asset(
                "assets/icons/ic_time.png",
                color: Colors.white,
              ),
            ),
            icon: Image.asset("assets/icons/ic_time.png"),
            label: selectedIndex == 4 ? "Time" : "",
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              backGrounds[selectedIndex],
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Center(
              child: Column(
                children: [
                  Image.asset("assets/images/title_image.png"),
                  // HomeView.onClicked? SearchView():
                  screens[selectedIndex]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
