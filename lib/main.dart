import 'package:cs_y3_t1_mobile_project/data/app_data.dart';
import 'package:cs_y3_t1_mobile_project/ui/app_colors.dart';
import 'package:cs_y3_t1_mobile_project/ui/screens/home/home_screen.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.indigo, onSurface: Colors.black),
        scaffoldBackgroundColor: AppColors.slateLight,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.indigo,
          foregroundColor: AppColors.mint,
          toolbarHeight: 64,
          titleSpacing: 20,
          titleTextStyle: TextStyle(color: AppColors.mint, fontSize: 19, fontWeight: FontWeight.bold),
        ),
        dialogTheme: const DialogThemeData(backgroundColor: AppColors.cream),
        chipTheme: const ChipThemeData(backgroundColor: AppColors.cream, side: BorderSide(color: AppColors.indigo)),
        bottomSheetTheme: const BottomSheetThemeData(backgroundColor: AppColors.cream),
      ),
      home: HomeScreen(
        data: AppData(),
      ),
    ),
  );
}
