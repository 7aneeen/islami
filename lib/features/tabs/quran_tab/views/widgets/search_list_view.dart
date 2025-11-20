import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/tabs/quran_tab/models/quran_model.dart';
import 'package:islami/features/tabs/quran_tab/views/quran_details_view.dart';
import 'package:islami/features/tabs/quran_tab/views/widgets/sura_list_view.dart';

class SearchListView extends StatelessWidget {
  final String query;

  const SearchListView({super.key, required this.query});

  @override
  Widget build(BuildContext context) {
    List<SuraDetailsModel> listToShow = [];

    if (query.trim().isEmpty) {
      return SuraListView();
      
    }

    String q = query.toLowerCase();

    for (int i = 0; i < SuraDetailsModel.arabicQuranSuras.length; i++) {
      String arabic = SuraDetailsModel.arabicQuranSuras[i];
      String english = SuraDetailsModel.englishQuranSuras[i];
      String ayat = SuraDetailsModel.AyaNumber[i];

      if (arabic.contains(q) ||
          english.toLowerCase().contains(q) ||
          ayat.contains(q)) {
        listToShow.add(
          SuraDetailsModel(
            arabicName: arabic,
            englishName: english,
            verses: int.parse(ayat),
          ),
        );
      }
    }

    return Expanded(
      child: ListView.separated(
        // shrinkWrap: true,
        // physics: NeverScrollableScrollPhysics(),
        separatorBuilder: (context, index) {
          return Divider(endIndent: 64.w, indent: 64.w);
        },
        itemCount: listToShow.length,
        itemBuilder: (context, index) {
          var s = listToShow[index];
          return InkWell(
            onTap: () {
              Navigator.pushNamed(
                context,
                QuranDetailsView.route,
                arguments: SuraDetailsModel(
                  arabicName: SuraDetailsModel.arabicQuranSuras[index],
                  englishName: SuraDetailsModel.englishQuranSuras[index],
                  verses: index,
                ),
              );
            },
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
                      listToShow[index].englishName,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20.sp,
                      ),
                    ),
                    Text(
                      "${listToShow[index].verses} Verses",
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
                  listToShow[index].arabicName,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20.sp,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

//  ListView.separated(
//       scrollDirection: Axis.vertical,
//       itemBuilder: (context, index) {
//         return SuraListItem(index: index,);
//       },
//       separatorBuilder: (context, index) {
//         return Divider(
//           endIndent: 64.w,
//           indent: 64.w,
//         );
//       },
//       itemCount: SuraDetailsModel.AyaNumber.length,
//     );
