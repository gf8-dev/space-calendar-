import 'package:flutter/material.dart';

/// Paleta Everforest Dark Hard (tema escuro) e Everforest Light Hard (tema claro).
///
/// Os nomes dos campos vêm do tema antigo e viraram só "posições" de cor:
/// `sumiInk*` são os fundos, `fujiWhite`/`oldWhite`/`fujiGray` os textos e
/// `carpYellow` é a cor de destaque (o verde do Everforest).

/// Cores fixas dos desenhos em pixel art (personagem, cena, chama): não
/// mudam com o tema. Sempre Everforest Dark Hard.
abstract final class Px {
  static const sumiInk0 = Color(0xFF1E2326); // bg_dim
  static const sumiInk3 = Color(0xFF272E33); // bg0
  static const sumiInk4 = Color(0xFF2E383C); // bg1
  static const sumiInk5 = Color(0xFF414B50); // bg3
  static const sumiInk6 = Color(0xFF495156); // bg4
  static const fujiWhite = Color(0xFFD3C6AA); // fg
  static const oldWhite = Color(0xFF9DA9A0); // grey2
  static const fujiGray = Color(0xFF7A8478); // grey0
  static const springViolet1 = Color(0xFF859289); // grey1
  static const oniViolet = Color(0xFFD699B6); // purple
  static const crystalBlue = Color(0xFF7FBBB3); // blue
  static const springBlue = Color(0xFF83C092); // aqua
  static const lightBlue = Color(0xFF7FBBB3); // blue
  static const waveBlue1 = Color(0xFF384B55); // bg_blue
  static const waveBlue2 = Color(0xFF3C4841); // bg_green
  static const springGreen = Color(0xFFA7C080); // green
  static const autumnGreen = Color(0xFF83C092); // aqua
  static const carpYellow = Color(0xFFA7C080); // green (destaque)
  static const boatYellow2 = Color(0xFFDBBC7F); // yellow
  static const surimiOrange = Color(0xFFE69875); // orange
  static const autumnRed = Color(0xFFE67E80); // red
  static const waveRed = Color(0xFFE67E80); // red
  static const sakuraPink = Color(0xFFD699B6); // purple
}

/// Cores da interface. O tema escuro é o Everforest Dark Hard; o claro é o
/// Everforest Light Hard. Mudam com [light].
abstract final class Kanagawa {
  /// Tema claro ligado (ver Ajustes).
  static bool light = false;

  static Color get sumiInk0 => light ? const Color(0xFFF2EFDF) : Px.sumiInk0;
  static Color get sumiInk3 => light ? const Color(0xFFFFFBEF) : Px.sumiInk3;
  static Color get sumiInk4 => light ? const Color(0xFFF8F5E4) : Px.sumiInk4;
  static Color get sumiInk5 => light ? const Color(0xFFE8E5D5) : Px.sumiInk5;
  static Color get sumiInk6 => light ? const Color(0xFFBEC5B2) : Px.sumiInk6;
  static Color get fujiWhite => light ? const Color(0xFF5C6A72) : Px.fujiWhite;
  static Color get oldWhite => light ? const Color(0xFF829181) : Px.oldWhite;
  static Color get fujiGray => light ? const Color(0xFF939F91) : Px.fujiGray;
  static Color get springViolet1 => light ? const Color(0xFF829181) : Px.springViolet1;
  static Color get oniViolet => light ? const Color(0xFFDF69BA) : Px.oniViolet;
  static Color get crystalBlue => light ? const Color(0xFF3A94C5) : Px.crystalBlue;
  static Color get springBlue => light ? const Color(0xFF35A77C) : Px.springBlue;
  static Color get lightBlue => light ? const Color(0xFF3A94C5) : Px.lightBlue;
  static Color get waveBlue1 => light ? const Color(0xFFECF5ED) : Px.waveBlue1;
  static Color get waveBlue2 => light ? const Color(0xFFBEC5B2) : Px.waveBlue2;
  static Color get springGreen => light ? const Color(0xFF8DA101) : Px.springGreen;
  static Color get autumnGreen => light ? const Color(0xFF35A77C) : Px.autumnGreen;
  static Color get carpYellow => light ? const Color(0xFF8DA101) : Px.carpYellow;
  static Color get boatYellow2 => light ? const Color(0xFFDFA000) : Px.boatYellow2;
  static Color get surimiOrange => light ? const Color(0xFFF57D26) : Px.surimiOrange;
  static Color get autumnRed => light ? const Color(0xFFF85552) : Px.autumnRed;
  static Color get waveRed => light ? const Color(0xFFF85552) : Px.waveRed;
  static Color get sakuraPink => light ? const Color(0xFFDF69BA) : Px.sakuraPink;

  /// Cor de categoria (pastel) legível no tema atual.
  static Color ink(Color c) => light ? Color.lerp(c, const Color(0xFF000000), .35)! : c;
}

/// Tipografia: JetBrains Mono (vai dentro do APK, em assets/fonts).
/// `display` é a versão extra negrito para títulos; os tamanhos seguem a
/// escala antiga das telas e são ajustados aqui para a fonte mono.
abstract final class PixelText {
  static const family = 'JetBrainsMono';
  static const bodyFamily = family;

  static TextStyle display(double size, {Color? color}) => TextStyle(
      fontFamily: family,
      fontSize: size * 1.45,
      fontWeight: FontWeight.w800,
      color: color ?? Kanagawa.fujiWhite,
      height: 1.25,
      letterSpacing: .4);

  static TextStyle body(double size, {Color? color}) =>
      TextStyle(fontFamily: family, fontSize: size * .9, color: color ?? Kanagawa.fujiWhite, height: 1.35);
}

ThemeData buildKanagawaTheme() {
  final base = ThemeData(
    useMaterial3: true,
    brightness: Kanagawa.light ? Brightness.light : Brightness.dark,
    scaffoldBackgroundColor: Kanagawa.sumiInk3,
    colorScheme: (Kanagawa.light ? ColorScheme.light : ColorScheme.dark)(
      surface: Kanagawa.sumiInk4,
      primary: Kanagawa.carpYellow,
      onPrimary: Kanagawa.sumiInk0,
      secondary: Kanagawa.springBlue,
      onSecondary: Kanagawa.sumiInk0,
      error: Kanagawa.autumnRed,
      onSurface: Kanagawa.fujiWhite,
    ),
  );
  return base.copyWith(
    textTheme: base.textTheme.apply(
      fontFamily: PixelText.bodyFamily,
      bodyColor: Kanagawa.fujiWhite,
      displayColor: Kanagawa.fujiWhite,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Kanagawa.sumiInk0,
      foregroundColor: Kanagawa.fujiWhite,
      titleTextStyle: PixelText.display(12, color: Kanagawa.carpYellow),
      elevation: 0,
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Kanagawa.sumiInk0,
      indicatorColor: Kanagawa.waveBlue2,
      labelTextStyle: WidgetStatePropertyAll(PixelText.display(7)),
      iconTheme: WidgetStatePropertyAll(IconThemeData(color: Kanagawa.fujiWhite)),
      indicatorShape: const RoundedRectangleBorder(),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: Kanagawa.sumiInk4,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Kanagawa.sumiInk0, width: 4),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: Kanagawa.carpYellow,
      contentTextStyle: PixelText.display(8, color: Kanagawa.sumiInk0),
      shape: const RoundedRectangleBorder(),
      behavior: SnackBarBehavior.floating,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Kanagawa.sumiInk0,
      border: const OutlineInputBorder(borderRadius: BorderRadius.zero, borderSide: BorderSide.none),
    ),
  );
}
