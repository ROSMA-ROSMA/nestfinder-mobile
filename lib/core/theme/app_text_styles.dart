import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class AppTextStyles{

  //titres 

  static TextStyle get heading1 => GoogleFonts.poppins( fontSize: 28, fontWeight: FontWeight.w600,);

  static final heading2 = GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.w600,);

  static final heading3 = GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600,);

  //corps

  static final bodyLarge = GoogleFonts.poppins(fontSize: 16,);

  static final bodyMeduim = GoogleFonts.poppins(fontSize:14,);

  static final bodySmall = GoogleFonts.poppins(fontSize: 12,);

  //labels

  static final labelBold = GoogleFonts.poppins(fontSize: 14 , fontWeight: FontWeight.bold,);

  static final caption = GoogleFonts.poppins(fontSize:11, );



}