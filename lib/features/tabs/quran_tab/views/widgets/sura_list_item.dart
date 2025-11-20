import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/quran_tab/models/quran_model.dart';
import 'package:islami/features/tabs/quran_tab/views/quran_details_view.dart';

class SuraListItem extends StatelessWidget {
  SuraListItem({super.key, required this.index});
  int index;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, QuranDetailsView.route,
                arguments: SuraDetailsModel(
                    arabicName: SuraDetailsModel.arabicQuranSuras[index],
                    englishName: SuraDetailsModel.englishQuranSuras[index],
                    verses: index),);
      },
      child: Container(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  "assets/images/Sura Number.png",
                  color: Colors.white,
                ),
                Text(
                  "${index + 1}",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16.sp,
                  ),
                ),
              ],
            ),

            SizedBox(width: 25.w),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  SuraDetailsModel.englishQuranSuras[index],
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
                Text(
                  "${SuraDetailsModel.AyaNumber[index]} Verses",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
                ),
              ],
            ),
            Spacer(),

            Text(
              SuraDetailsModel.arabicQuranSuras[index],
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 20.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
