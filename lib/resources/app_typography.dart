import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTypography {
  // Inter (Light, Medium, Bold, Extra Bold)
  static TextStyle interLight(double size) => GoogleFonts.inter(
      fontSize: size.sp, fontWeight: FontWeight.w400, letterSpacing: 0);

  static TextStyle interMedium(double size) => GoogleFonts.inter(
      fontSize: size.sp, fontWeight: FontWeight.w500, letterSpacing: 0);

  static TextStyle interBold(double size) => GoogleFonts.inter(
      fontSize: size.sp, fontWeight: FontWeight.w600, letterSpacing: 0);

  static TextStyle interExtraBold(double size) => GoogleFonts.inter(
      fontSize: size.sp, fontWeight: FontWeight.w700, letterSpacing: 0);

  // Playfair Display (Medium, Bold, ExtraBold)
  static TextStyle playfairMedium(double size) => GoogleFonts.playfairDisplay(
      fontSize: size.sp, fontWeight: FontWeight.w500, letterSpacing: 0);

  static TextStyle playfairBold(double size) => GoogleFonts.playfairDisplay(
      fontSize: size.sp, fontWeight: FontWeight.w600, letterSpacing: 0);

  static TextStyle playfairExtraBold(double size) =>
      GoogleFonts.playfairDisplay(
          fontSize: size.sp, fontWeight: FontWeight.w700, letterSpacing: 0);

  // Predefined sizes for Inter
  static TextStyle get inter10Light => interLight(10);
  static TextStyle get inter12Light => interLight(12);
  static TextStyle get inter14Light => interLight(14);
  static TextStyle get inter16Light => interLight(16);
  static TextStyle get inter18Light => interLight(18);
  static TextStyle get inter20Light => interLight(20);
  static TextStyle get inter22Light => interLight(22);
  static TextStyle get inter24Light => interLight(24);
  static TextStyle get inter26Light => interLight(26);
  static TextStyle get inter28Light => interLight(28);
  static TextStyle get inter30Light => interLight(30);
  static TextStyle get inter32Light => interLight(32);
  static TextStyle get inter34Light => interLight(34);
  static TextStyle get inter36Light => interLight(36);
  static TextStyle get inter38Light => interLight(38);
  static TextStyle get inter40Light => interLight(40);

  static TextStyle get inter10Medium => interMedium(10);
  static TextStyle get inter12Medium => interMedium(12);
  static TextStyle get inter14Medium => interMedium(14);
  static TextStyle get inter16Medium => interMedium(16);
  static TextStyle get inter18Medium => interMedium(18);
  static TextStyle get inter20Medium => interMedium(20);
  static TextStyle get inter22Medium => interMedium(22);
  static TextStyle get inter24Medium => interMedium(24);
  static TextStyle get inter26Medium => interMedium(26);
  static TextStyle get inter28Medium => interMedium(28);
  static TextStyle get inter30Medium => interMedium(30);
  static TextStyle get inter32Medium => interMedium(32);
  static TextStyle get inter34Medium => interMedium(34);
  static TextStyle get inter36Medium => interMedium(36);
  static TextStyle get inter38Medium => interMedium(38);
  static TextStyle get inter40Medium => interMedium(40);

  static TextStyle get inter10Bold => interBold(10);
  static TextStyle get inter12Bold => interBold(12);
  static TextStyle get inter14Bold => interBold(14);
  static TextStyle get inter16Bold => interBold(16);
  static TextStyle get inter18Bold => interBold(18);
  static TextStyle get inter20Bold => interBold(20);
  static TextStyle get inter22Bold => interBold(22);
  static TextStyle get inter24Bold => interBold(24);
  static TextStyle get inter26Bold => interBold(26);
  static TextStyle get inter28Bold => interBold(28);
  static TextStyle get inter30Bold => interBold(30);
  static TextStyle get inter32Bold => interBold(32);
  static TextStyle get inter34Bold => interBold(34);
  static TextStyle get inter36Bold => interBold(36);
  static TextStyle get inter38Bold => interBold(38);
  static TextStyle get inter40Bold => interBold(40);

  static TextStyle get inter10ExtraBold => interExtraBold(10);
  static TextStyle get inter12ExtraBold => interExtraBold(12);
  static TextStyle get inter14ExtraBold => interExtraBold(14);
  static TextStyle get inter16ExtraBold => interExtraBold(16);
  static TextStyle get inter18ExtraBold => interExtraBold(18);
  static TextStyle get inter20ExtraBold => interExtraBold(20);
  static TextStyle get inter22ExtraBold => interExtraBold(22);
  static TextStyle get inter24ExtraBold => interExtraBold(24);
  static TextStyle get inter26ExtraBold => interExtraBold(26);
  static TextStyle get inter28ExtraBold => interExtraBold(28);
  static TextStyle get inter30ExtraBold => interExtraBold(30);
  static TextStyle get inter32ExtraBold => interExtraBold(32);
  static TextStyle get inter34ExtraBold => interExtraBold(34);
  static TextStyle get inter36ExtraBold => interExtraBold(36);
  static TextStyle get inter38ExtraBold => interExtraBold(38);
  static TextStyle get inter40ExtraBold => interExtraBold(40);

  // Predefined sizes for Playfair Display
  static TextStyle get playfair10Medium => playfairMedium(10);
  static TextStyle get playfair12Medium => playfairMedium(12);
  static TextStyle get playfair14Medium => playfairMedium(14);
  static TextStyle get playfair16Medium => playfairMedium(16);
  static TextStyle get playfair18Medium => playfairMedium(18);
  static TextStyle get playfair20Medium => playfairMedium(20);
  static TextStyle get playfair22Medium => playfairMedium(22);
  static TextStyle get playfair24Medium => playfairMedium(24);
  static TextStyle get playfair26Medium => playfairMedium(26);
  static TextStyle get playfair28Medium => playfairMedium(28);
  static TextStyle get playfair30Medium => playfairMedium(30);
  static TextStyle get playfair32Medium => playfairMedium(32);
  static TextStyle get playfair34Medium => playfairMedium(34);
  static TextStyle get playfair36Medium => playfairMedium(36);
  static TextStyle get playfair38Medium => playfairMedium(38);
  static TextStyle get playfair40Medium => playfairMedium(40);

  static TextStyle get playfair10Bold => playfairBold(10);
  static TextStyle get playfair12Bold => playfairBold(12);
  static TextStyle get playfair14Bold => playfairBold(14);
  static TextStyle get playfair16Bold => playfairBold(16);
  static TextStyle get playfair18Bold => playfairBold(18);
  static TextStyle get playfair20Bold => playfairBold(20);
  static TextStyle get playfair22Bold => playfairBold(22);
  static TextStyle get playfair24Bold => playfairBold(24);
  static TextStyle get playfair26Bold => playfairBold(26);
  static TextStyle get playfair28Bold => playfairBold(28);
  static TextStyle get playfair30Bold => playfairBold(30);
  static TextStyle get playfair32Bold => playfairBold(32);
  static TextStyle get playfair34Bold => playfairBold(34);
  static TextStyle get playfair36Bold => playfairBold(36);
  static TextStyle get playfair38Bold => playfairBold(38);
  static TextStyle get playfair40Bold => playfairBold(40);

  static TextStyle get playfair10ExtraBold => playfairExtraBold(10);
  static TextStyle get playfair12ExtraBold => playfairExtraBold(12);
  static TextStyle get playfair14ExtraBold => playfairExtraBold(14);
  static TextStyle get playfair16ExtraBold => playfairExtraBold(16);
  static TextStyle get playfair18ExtraBold => playfairExtraBold(18);
  static TextStyle get playfair20ExtraBold => playfairExtraBold(20);
  static TextStyle get playfair22ExtraBold => playfairExtraBold(22);
  static TextStyle get playfair24ExtraBold => playfairExtraBold(24);
  static TextStyle get playfair26ExtraBold => playfairExtraBold(26);
  static TextStyle get playfair28ExtraBold => playfairExtraBold(28);
  static TextStyle get playfair30ExtraBold => playfairExtraBold(30);
  static TextStyle get playfair32ExtraBold => playfairExtraBold(32);
  static TextStyle get playfair34ExtraBold => playfairExtraBold(34);
  static TextStyle get playfair36ExtraBold => playfairExtraBold(36);
  static TextStyle get playfair38ExtraBold => playfairExtraBold(38);
  static TextStyle get playfair40ExtraBold => playfairExtraBold(40);
}
