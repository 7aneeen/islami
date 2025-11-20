import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/custom_text_field.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/search_list_view.dart';

class SearchView extends StatefulWidget {
   SearchView({super.key, required this.query});
  String query;
  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(20.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20.h),
      
          // Text(
          //   "Suras List",
          //   style: TextStyle(
          //     color: Colors.white,
          //     fontSize: 16.sp,
          //     fontWeight: FontWeight.bold,
          //   ),
          // ),
          SizedBox(height: 10.h),
      
          Expanded(child: SearchListView(query: widget.query)),
        ],
      ),
    );
  }
}
