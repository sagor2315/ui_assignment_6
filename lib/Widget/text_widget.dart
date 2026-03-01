import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

class TextWidget extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double fontSize;
  final Color color;
  final double letterSpacing;
  final double height;
  final String fontName;

  const TextWidget({
    super.key,
    required this.text,
    this.fontSize = 13,
    this.fontWeight = FontWeight.w900,
    this.color = const Color(0xFF000000),
    this.letterSpacing = 0.52,
    this.height = 1,
    this.fontName = 'roboto'
  });

  @override
  Widget build(BuildContext context){
    TextStyle selectedStyle = fontName.toLowerCase() == "comfortaa"
        ? GoogleFonts.comfortaa(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing
          )
        : GoogleFonts.roboto(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
          letterSpacing: letterSpacing
          );
    return Text(
      text,
      style: selectedStyle.copyWith()
    );
  }
}