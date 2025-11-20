import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MostRecentlyItem extends StatelessWidget {
  const MostRecentlyItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 283.w,
        height: 150.h,
        margin: EdgeInsets.only(top: 10.h, right: 10.w, bottom: 10.h),
        decoration: BoxDecoration(
          color: Color(0xFFFFD482),
          borderRadius: BorderRadius.circular(20.r),
        ),
        padding: EdgeInsets.only(top: 7.h, bottom: 7.h, left: 17.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Al-Anbiya",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.sp),
                ),
                Text(
                  "الأنبياء",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24.sp),
                ),
                Text(
                  "112 verses",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
                ),
              ],
            ),
            Image.asset("assets/images/img_most_recent.png"),
          ],
        ),
      );
  }
}