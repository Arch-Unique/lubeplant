import 'package:flutter/material.dart';

abstract class AppColors {
  static const Color primaryColorBackground = Color(0xFFFFFFFF);

// Text Colors
static const Color textColor = Color(0xFF1A1A1A);           // Slightly softer than pure black
static const Color darkTextColor = Color(0xFF121212);       // Keep as is for emphasis
static const Color lightTextColor = Color(0xFF757575);      // Better contrast than your original
static const Color lightTextColor2 = Color(0xFF9E9E9E);     // Lighter secondary text
static const Color containerColor = Color(0xFFF5F5F5);      // Softer than #DDDDDD

// Action Colors
static const Color disabledColor = Color(0xFFBDBDBD);       // Slightly lighter, more accessible
static const Color accentColor = Color(0xFFF37D43);         // Keep your orange accent

// Border & Interactive Colors
static Color borderColor = const Color(0xFF941D3A).withOpacity(0.20);  // Use primary color for borders
static const Color circleBorderColor = Color(0xFFE8E8E8);   // Softer than original
static Color textBorderColor = const Color(0xFF941D3A).withOpacity(0.08);  // Subtle primary tint

// Input Field Colors
static const Color textFieldColor = Color(0xFFFAF7F8);      // Warmer, subtle pink-white
static const Color searchIconColor = Color(0xFFB0B0B0);     // Slightly darker for better visibility
static const Color searchTextColor = Color(0xFF8A8A8A);     // Better contrast for readability

// Additional suggested colors for consistency
static const Color successColor = Color(0xFF4CAF50);        
static const Color warningColor = Color(0xFFFF9800);        
static const Color errorColor = Color(0xFFE53935);         
static const Color infoColor = Color(0xFF2196F3);           

  //Other Colors
  static const Color red = Color(0xFFFF272B);
  static const Color green = Color(0xFF1FFF1F);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color grey = Colors.grey;
  static const Color transparent = Colors.transparent;

  static const int _primaryColorValue = 0xFF941D3A;

static const MaterialColor primaryColor = MaterialColor(
  _primaryColorValue,
  <int, Color>{
    50: Color(0xFFFCE4E8),  // Lightest shade
    100: Color(0xFFF8BCC6), // Light shade
    200: Color(0xFFF290A1), // Lighter shade
    300: Color(0xFFED647C), // Mid-light shade
    400: Color(0xFFE94260), // Mid shade
    500: Color(_primaryColorValue), // Base color #941D3A
    600: Color(0xFF851A35), // Darker shade
    700: Color(0xFF74152F), // Even darker
    800: Color(0xFF631129), // Darker still
    900: Color(0xFF4A0A1E), // Darkest shade
  },
);

}
