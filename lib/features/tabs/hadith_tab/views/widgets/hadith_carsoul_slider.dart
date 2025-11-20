import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/app_colors.dart';
import 'package:islami/features/tabs/hadith_tab/models/hadith_model.dart';
import 'package:islami/features/tabs/hadith_tab/views/hadith_details_view.dart';

class HadithCarsoulSlider extends StatelessWidget {
  const HadithCarsoulSlider({super.key});

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return CarouselSlider.builder(
      itemCount: HadithModel.hadethList.length,
      itemBuilder:
          (BuildContext context, int itemIndex, int pageViewIndex) => InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                HadithDetailsView.route,
                arguments: HadithModel(
                  title: HadithModel.hadethList[itemIndex].title,
                  content: HadithModel.hadethList[itemIndex].content,
                  index: itemIndex,
                ),
              );
            },
            child: Container(
              height: 580.h,
              width: 300.w,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(20.r),
                image: DecorationImage(
                  image: AssetImage("assets/images/hadith_item.png"),
                  fit: BoxFit.fill,
                ),
              ),
              child:
                  HadithModel.hadethList[itemIndex].content.isEmpty
                      ? Center(child: CircularProgressIndicator())
                      : Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 30.h,
                          horizontal: 20.w,
                        ),
                        child: Column(
                          children: [
                            Text(
                              "${HadithModel.hadethList[itemIndex].title}",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 24.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),

                            SizedBox(height: 10.h),
                            Text(
                              "${HadithModel.hadethList[itemIndex].content}",
                              maxLines: 10,
                              overflow: TextOverflow.ellipsis,
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
            ),
          ),
      options: CarouselOptions(
        height: height * 0.6,
        aspectRatio: 16 / 9,
        viewportFraction: 0.7,
        initialPage: 0,
        reverse: false,
        enlargeCenterPage: true,
        enlargeFactor: 0.25,
        scrollDirection: Axis.horizontal,
      ),
    );
  }
}
