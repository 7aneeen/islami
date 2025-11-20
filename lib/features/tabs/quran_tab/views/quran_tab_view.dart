import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/quran_tab/views/search_view.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/custom_text_field.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/most_recently_list_view.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/sura_list_view.dart';

class QuranTabView extends StatefulWidget {
  const QuranTabView({super.key});
  static bool onClicked = false;

  @override
  State<QuranTabView> createState() => _QuranTabViewState();
}

class _QuranTabViewState extends State<QuranTabView> {
  String query = "";

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // CustomTextField(onSearchChanged: (value) {
          //     setState(() {
          //       query = value;
          //     });
          //   },
            
          //   ),

          QuranTabView.onClicked? 
          SearchView(query: query,):
            Column(
        // crossAxisAlignment: CrossAxisAlignment.start,

              children: [
  SizedBox(height: 20.h),
          Text(
            "Most Recently",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          
           MostRecentlyListView(),
           
          
            SizedBox(height: 20.h),
          Text(
            "Suras List",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
            SizedBox(height: 10.h),
      
            
          
          Expanded(child: SuraListView()),
      
              ],
            )


        
        ],
      ),
    );
  }
}