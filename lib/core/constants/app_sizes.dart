import 'package:flutter/material.dart';

class Sizes {
  // Padding and Margins
  static const double p4 = 4.0;
  static const double p8 = 8.0;
  static const double p12 = 12.0;
  static const double p16 = 16.0;
  static const double p20 = 20.0;
  static const double p24 = 24.0;
  static const double p32 = 32.0;
  static const double p48 = 48.0;
  static const double p64 = 64.0;

  // Border Radii
  static const double radius8 = 8.0;
  static const double radius16 = 16.0;
  static const double radius24 = 24.0;
}

class Gaps {
  // Horizontal Gaps
  static const Widget w4 = SizedBox(width: Sizes.p4);
  static const Widget w8 = SizedBox(width: Sizes.p8);
  static const Widget w12 = SizedBox(width: Sizes.p12);
  static const Widget w16 = SizedBox(width: Sizes.p16);
  static const Widget w24 = SizedBox(width: Sizes.p24);
  static const Widget w32 = SizedBox(width: Sizes.p32);

  // Vertical Gaps
  static const Widget h4 = SizedBox(height: Sizes.p4);
  static const Widget h8 = SizedBox(height: Sizes.p8);
  static const Widget h12 = SizedBox(height: Sizes.p12);
  static const Widget h16 = SizedBox(height: Sizes.p16);
  static const Widget h24 = SizedBox(height: Sizes.p24);
  static const Widget h32 = SizedBox(height: Sizes.p32);
}