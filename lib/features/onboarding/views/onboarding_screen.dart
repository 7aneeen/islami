import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/home/views/home_view.dart';
import 'package:islami/features/onboarding/model/onboarding_data.dart';
import 'package:islami/features/onboarding/views/widgets/onboarding_content_widget.dart';

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});
  static String route = "onboarding";

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  List<OnboardingData> pages = [
    OnboardingData(
      image: "assets/images/onboarding1.png",
      title: "Welcome To Islmi App",
      description: null,
    ),
    OnboardingData(
      image: "assets/images/onboarding2.png",
      title: "Welcome To Islami",
      description: "We Are Very Excited To Have You In Our Community",
    ),
    OnboardingData(
      image: "assets/images/onboarding3.png",
      title: "Reading the Quran",
      description: "Read, and your Lord is the Most Generous",
    ),
    OnboardingData(
      image: "assets/images/onboarding4.png",
      title: "Bearish",
      description: "Praise the name of your Lord, the Most High",
    ),
    OnboardingData(
      image: "assets/images/onboarding5.png",
      title: "Holy Quran Radio",
      description:
          "You can listen to the Holy Quran Radio through the application for free and easily",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF202020),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Image.asset("assets/images/title_image.png"),
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: pages.length,
                  onPageChanged:
                      (index) => setState(() => _currentPage = index),
                  itemBuilder:
                      (_, index) =>
                          OnboardingContentWidget(onboardingData: pages[index]),
                ),
              ),

              Stack(
                alignment: Alignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      pages.length,
                      (index) => AnimatedContainer(
                        duration: Duration(milliseconds: 300),
                        margin: EdgeInsets.symmetric(horizontal: 4.w),
                        height: 8.h,
                        width: _currentPage == index ? 20.w : 8.w,
                        decoration: BoxDecoration(
                          color:
                              _currentPage == index
                                  ? Color(0xFFFFD482)
                                  : Color(0xFF707070),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _currentPage > 0
                          ? TextButton(
                            onPressed: () {
                              setState(() {
                                _currentPage--;
                                _controller.jumpToPage(_currentPage);
                              });
                            },
                            child: Text(
                              "Back",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFD482),
                              ),
                            ),
                          )
                          : SizedBox(width: 60.w),
                      _currentPage == 4
                          ? TextButton(
                            onPressed: () {
                              Navigator.pushNamed(context, HomeView.route);
                            },
                            child: Text(
                              "Finish",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFD482),
                              ),
                            ),
                          )
                          : TextButton(
                            onPressed: () {
                              setState(() {
                                _currentPage++;
                                _controller.jumpToPage(_currentPage);
                              });
                            },
                            child: Text(
                              "Next",
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFFFD482),
                              ),
                            ),
                          ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
