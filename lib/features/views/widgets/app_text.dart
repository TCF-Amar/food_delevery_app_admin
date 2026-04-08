import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';

enum TextVariant { small, normal, medium, large }

class AppText extends StatelessWidget {
  final String text;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;
  final double? letterSpacing;
  final double? wordSpacing;
  final double? height;
  final FontStyle? fontStyle;
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final List<Shadow>? shadows;
  final Color? backgroundColor;
  final Paint? foreground;
  final bool softWrap;
  final TextDirection? textDirection;
  final String? semanticsLabel;
  final TextBaseline? textBaseline;
  final bool? inherit;
  final TextVariant variant;

  const AppText(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.letterSpacing,
    this.wordSpacing,
    this.height,
    this.fontStyle,
    this.fontFamily,
    this.fontFamilyFallback,
    this.shadows,
    this.backgroundColor,
    this.foreground,
    this.softWrap = true,
    this.textDirection,
    this.semanticsLabel,
    this.textBaseline,
    this.inherit,
    this.variant = TextVariant.normal,
  });

  const AppText.small(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : variant = TextVariant.small,
       decoration = null,
       decorationColor = null,
       decorationStyle = null,
       decorationThickness = null,
       letterSpacing = null,
       wordSpacing = null,
       height = null,
       fontStyle = null,
       fontFamily = null,
       fontFamilyFallback = null,
       shadows = null,
       backgroundColor = null,
       foreground = null,
       softWrap = true,
       textDirection = null,
       semanticsLabel = null,
       textBaseline = null,
       inherit = null;

  const AppText.normal(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : variant = TextVariant.normal,
       decoration = null,
       decorationColor = null,
       decorationStyle = null,
       decorationThickness = null,
       letterSpacing = null,
       wordSpacing = null,
       height = null,
       fontStyle = null,
       fontFamily = null,
       fontFamilyFallback = null,
       shadows = null,
       backgroundColor = null,
       foreground = null,
       softWrap = true,
       textDirection = null,
       semanticsLabel = null,
       textBaseline = null,
       inherit = null;

  const AppText.medium(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : variant = TextVariant.medium,
       decoration = null,
       decorationColor = null,
       decorationStyle = null,
       decorationThickness = null,
       letterSpacing = null,
       wordSpacing = null,
       height = null,
       fontStyle = null,
       fontFamily = null,
       fontFamilyFallback = null,
       shadows = null,
       backgroundColor = null,
       foreground = null,
       softWrap = true,
       textDirection = null,
       semanticsLabel = null,
       textBaseline = null,
       inherit = null;

  const AppText.large(
    this.text, {
    super.key,
    this.fontSize,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
  }) : variant = TextVariant.large,
       decoration = null,
       decorationColor = null,
       decorationStyle = null,
       decorationThickness = null,
       letterSpacing = null,
       wordSpacing = null,
       height = null,
       fontStyle = null,
       fontFamily = null,
       fontFamilyFallback = null,
       shadows = null,
       backgroundColor = null,
       foreground = null,
       softWrap = true,
       textDirection = null,
       semanticsLabel = null,
       textBaseline = null,
       inherit = null;

  @override
  Widget build(BuildContext context) {
    // Resolve default sizing based on variant
    final double defaultSize;
    final FontWeight defaultWeight;

    switch (variant) {
      case TextVariant.small:
        defaultSize = 12;
        defaultWeight = FontWeight.normal;
        break;
      case TextVariant.normal:
        defaultSize = 14;
        defaultWeight = FontWeight.normal;
        break;
      case TextVariant.medium:
        defaultSize = 16;
        defaultWeight = FontWeight.w600;
        break;
      case TextVariant.large:
        defaultSize = 20;
        defaultWeight = FontWeight.bold;
        break;
    }

    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      softWrap: softWrap,
      textDirection: textDirection,
      semanticsLabel: semanticsLabel,
      style: TextStyle(
        fontSize: fontSize ?? defaultSize,
        fontWeight: fontWeight ?? defaultWeight,
        color: color ?? context.colors.textPrimary,
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        decorationThickness: decorationThickness,
        letterSpacing: letterSpacing,
        wordSpacing: wordSpacing,
        height: height,
        fontStyle: fontStyle,
        fontFamily: fontFamily,
        fontFamilyFallback: fontFamilyFallback,
        shadows: shadows,
        backgroundColor: backgroundColor,
        foreground: foreground,
        inherit: inherit ?? true,
      ),
    );
  }
}

