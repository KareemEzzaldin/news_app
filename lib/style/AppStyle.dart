import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/style/AppColors.dart';

class Appstyle {
  static ThemeData lightTheme = ThemeData(
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: TextTheme(
        headlineMedium: TextStyle(
          fontSize: 24.sp,
          color: Colors.white,
          fontWeight: FontWeight.w700
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 24.sp,
          color: AppColors.iconColor
        ),
        titleSmall: TextStyle(
          fontSize: 22.sp,
          fontWeight: FontWeight.w700,
          color: AppColors.geryColor
        )
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only
            (bottomLeft: Radius.circular(50.r),
              bottomRight: Radius.circular(50.r)
          )
        ),
        iconTheme: IconThemeData(
          color: Colors.white,
          size: 30.sp
        ),
        titleTextStyle: TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 22.sp,
          color: Colors.white
        ),
      ),
      colorScheme:.fromSeed(seedColor: Colors.deepPurple,
              primary: AppColors.primaryColor,),
          );
}