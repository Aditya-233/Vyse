import 'package:flutter/material.dart';

bool get tvLook => false;

@immutable
class TvTheme extends ThemeExtension<TvTheme> {
  const TvTheme({
    required this.border,
    required this.borderVariant,
    this.borderWidth = 3,
    this.cardScale = 1.1,
    this.surfaceScale = 1.1,
    this.buttonScale = 1.1,
    this.listScale = 1.05,
  });

  final Color border;
  final Color borderVariant;
  final double borderWidth;
  final double cardScale, surfaceScale, buttonScale, listScale;

  static TvTheme? maybeOf(BuildContext context) => Theme.of(context).extension<TvTheme>();
  static Duration get colourChange => Duration.zero;

  @override
  TvTheme copyWith({Color? border, Color? borderVariant, double? borderWidth}) => TvTheme(
        border: border ?? this.border,
        borderVariant: borderVariant ?? this.borderVariant,
        borderWidth: borderWidth ?? this.borderWidth,
        cardScale: cardScale,
        surfaceScale: surfaceScale,
        buttonScale: buttonScale,
        listScale: listScale,
      );

  @override
  TvTheme lerp(TvTheme? other, double t) => t < .5 || other == null ? this : other;
}

abstract final class BrandColors {
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color dark = Color(0xFF07070F);
  static const Color ink = Color(0xFFF3F4F6);
  static const Color accent = Color(0xFFFFA53A);
  static const Color background = Color(0xFF07070F);
  static const Color bg = Color(0xFF07070F);
}

ColorScheme tvColorScheme({Color? seed, Brightness? brightness}) =>
    const ColorScheme.dark();

TvTheme tvThemeFor([dynamic a, dynamic b]) => const TvTheme(
      border: BrandColors.white,
      borderVariant: Color(0x33FFFFFF),
    );
