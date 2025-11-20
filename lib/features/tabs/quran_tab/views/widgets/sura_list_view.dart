import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/quran_tab/models/quran_model.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/sura_list_item.dart';

class SuraListView extends StatelessWidget {
  const SuraListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.vertical,
      itemBuilder: (context, index) {
        return SuraListItem(index: index,);
      },
      separatorBuilder: (context, index) {
        return Divider(
          endIndent: 64.w,
          indent: 64.w,
        );
      },
      itemCount: SuraDetailsModel.AyaNumber.length,
    );
  }
}
