import 'package:flutter/material.dart';

class AppStyles {
  static const TextStyle _baseTextStyle = TextStyle(
    fontWeight: FontWeight.normal,
    color: Colors.black,
  );

  static final TextStyle headline1 = _baseTextStyle.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static final TextStyle subtitle = _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
  );

  static final TextStyle caption = _baseTextStyle.copyWith(fontSize: 12);

  static final TextStyle buttonTextDark = _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w300,
    color: Colors.white,
  );

  static final TextStyle buttonTextLight = _baseTextStyle.copyWith(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: Colors.black,
  );
}
