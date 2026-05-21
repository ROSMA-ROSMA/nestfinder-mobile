import'package:flutter/material.dart';

import'app_colors.dart';

class AppTheme{

  static ThemeData lightTheme = ThemeData(useMaterial3:true,

   colorScheme:ColorScheme.light(primary:AppColors.primary,secondary:AppColors.secondary),

   scaffoldBackgroundColor: AppColors.backgroundLight,

   elevatedButtonTheme:ElevatedButtonThemeData(

    style:ElevatedButton.styleFrom(backgroundColor: AppColors.primary,foregroundColor:Colors.white,

    minimumSize: const Size(double.infinity,50), 

   shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(8),), ),),

   inputDecorationTheme:

   InputDecorationTheme(border:OutlineInputBorder(borderRadius: BorderRadius.circular(8),),),

   cardTheme: CardThemeData (color: AppColors.surface , elevation: 3 , 

   shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(12),),),
   
  );
}