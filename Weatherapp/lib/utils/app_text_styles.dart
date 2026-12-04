import 'package:flutter/material.dart';

/// Text styles of the design (font family comes from the app theme: Poppins).
class AppText {
  static const TextStyle city = TextStyle(
    fontSize: 34, fontWeight: FontWeight.w700, color: Colors.white, height: 1.15);
  static const TextStyle cityCompact = TextStyle(
    fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white, height: 1.15);
  static const TextStyle temp = TextStyle(
    fontSize: 60, fontWeight: FontWeight.w300, color: Colors.white, height: 1.05);
  static const TextStyle tempCompact = TextStyle(
    fontSize: 26, fontWeight: FontWeight.w500, color: Colors.white);
  static const TextStyle condition = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white);
  static const TextStyle conditionCompact = TextStyle(
    fontSize: 15, fontWeight: FontWeight.w500, color: Colors.white);
  static const TextStyle dateLine = TextStyle(
    fontSize: 13, color: Color(0xCCFFFFFF));

  static const TextStyle tabActive = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white);
  static const TextStyle tabInactive = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w400, color: Color(0xB3FFFFFF));

  static const TextStyle pillTime = TextStyle(fontSize: 12, color: Colors.white);
  static const TextStyle pillPop = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1E3FD8));
  static const TextStyle pillTemp = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white);

  static const TextStyle section = TextStyle(
    fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white);
  static const TextStyle cardTitle = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white);
  static const TextStyle cardBody = TextStyle(fontSize: 13, color: Colors.white);
  static const TextStyle tileLabel = TextStyle(
    fontSize: 10.5, color: Color(0xD9FFFFFF));
  static const TextStyle tileValue = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white);

  static const TextStyle cityCardTemp = TextStyle(
    fontSize: 32, fontWeight: FontWeight.w700, color: Colors.white, height: 1.1);
  static const TextStyle cityCardCondition = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w500, color: Colors.white);
  static const TextStyle cityCardName = TextStyle(
    fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white);

  static const TextStyle title = TextStyle(
    fontSize: 20, fontWeight: FontWeight.w600, color: Colors.white);
}
