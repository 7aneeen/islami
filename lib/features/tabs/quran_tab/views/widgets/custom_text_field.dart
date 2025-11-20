import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami/features/home/views/home_view.dart';
import 'package:islami/features/tabs/quran_tab/views/quran_tab_view.dart';

class CustomTextField extends StatefulWidget {
  CustomTextField({super.key, required this.onSearchChanged});
  // static List<SuraDetailsModel> searchedSura = [];
  final Function(String) onSearchChanged;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return TextField(
            onTap: () {
              QuranTabView.onClicked = true;
              setState(() {});
            },
      onChanged: (value) {
  HomeView.onClicked = value.isNotEmpty;
  widget.onSearchChanged(value);
},

      style: TextStyle(color: Colors.white),
      cursorColor: Color(0xFFFFD482),
      decoration: InputDecoration(
        prefixIcon: Image.asset(
          "assets/icons/ic_quran.png",
          color: Color(0xFFFFD482),
        ),
        hintText: "Sura Name",
        hintStyle: TextStyle(
          color: Colors.white,
          fontSize: 16.sp,
          fontWeight: FontWeight.bold,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFFFD482)),
          borderRadius: BorderRadius.circular(10.r),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFFFD482)),
          borderRadius: BorderRadius.circular(10.r),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFFFD482)),
          borderRadius: BorderRadius.circular(10.r),
        ),
      ),
    );
  }
}
