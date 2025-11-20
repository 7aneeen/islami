import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SebhaTabView extends StatefulWidget {
  SebhaTabView({super.key});

  @override
  State<SebhaTabView> createState() => _SebhaTabViewState();
}

class _SebhaTabViewState extends State<SebhaTabView> {
  double turn = 0;
  int counter = 33;
  int cycle = 1;
  int counter133 = 33;
  int counter233 = 34;
  int counter34 = 35;
  String zekr = "سبحان الله";

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "سَبِّحِ اسْمَ رَبِّكَ الأعلى",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 36.sp,
          ),
        ),
        SizedBox(height: 20.h),
        Image.asset("assets/images/sebha_top.png"),
        InkWell(
          onTap: () {
            setState(() {
              turn += 1 / 30;

              if (counter > 0) {
                counter--;
              }
              if (counter == 0 && cycle == 1) {
                cycle = 2;
                counter = 34;
                zekr = "الحمد لله";
                counter--;
              }
              if (counter == 0 && cycle == 2) {
                cycle = 3;
                zekr = "الله اكبر";
                counter = 35;
                counter--;
              }
            });
          },
          child: Stack(
            alignment: Alignment.center,
            children: [
              AnimatedRotation(
                turns: turn,
                duration: Duration(milliseconds: 300),
                child: Container(
                  width: 370.w,
                  height: 370.h,
                  child: Image.asset(
                    "assets/images/SebhaBody 1.png",
                    width: 370.w,
                    height: 370.h,
                  ),
                ),
              ),
              Column(
                children: [
                  Text(
                    zekr,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 36.sp,
                    ),
                  ),
                  Text(
                    "$counter",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 36.sp,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
