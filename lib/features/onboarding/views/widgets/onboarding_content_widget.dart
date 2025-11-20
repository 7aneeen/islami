import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/onboarding/model/onboarding_data.dart';

class OnboardingContentWidget extends StatelessWidget {
  OnboardingContentWidget({super.key, required this.onboardingData});
  OnboardingData onboardingData;
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Image.asset(onboardingData.image),
          SizedBox(height: 15.h,),
          Text(
            onboardingData.title,
            style: TextStyle(color: Color(0xFFE2BE7F),fontSize: 24.sp,fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 30.h,),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              onboardingData.description ?? "",
              style: TextStyle(color: Color(0xFFE2BE7F),fontSize: 20.sp,fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          ]));
  }
}
