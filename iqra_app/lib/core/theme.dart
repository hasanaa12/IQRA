import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

/// Colour tokens used by every screen. Reached with `context.c`.
@immutable
class IqraColors extends ThemeExtension<IqraColors> {
  const IqraColors({
    required this.bg,
    required this.surface,
    required this.surfaceAlt,
    required this.sidebar,
    required this.text,
    required this.textSecondary,
    required this.separator,
    required this.accent,
    required this.onAccent,
    required this.paper,
    required this.ink,
    required this.dark,
  });

  final Color bg, surface, surfaceAlt, sidebar, text, textSecondary, separator, accent, onAccent, paper, ink;
  final bool dark;

  Color get tint => accent.withValues(alpha: dark ? 0.22 : 0.12);

  IqraColors withAccent(Color? a) {
    if (a == null) return this;
    return copyWith(accent: a, onAccent: onFor(a));
  }

  @override
  IqraColors copyWith({Color? accent, Color? onAccent}) => IqraColors(
        bg: bg,
        surface: surface,
        surfaceAlt: surfaceAlt,
        sidebar: sidebar,
        text: text,
        textSecondary: textSecondary,
        separator: separator,
        accent: accent ?? this.accent,
        onAccent: onAccent ?? this.onAccent,
        paper: paper,
        ink: ink,
        dark: dark,
      );

  @override
  IqraColors lerp(ThemeExtension<IqraColors>? other, double t) {
    if (other is! IqraColors) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return IqraColors(
      bg: l(bg, other.bg),
      surface: l(surface, other.surface),
      surfaceAlt: l(surfaceAlt, other.surfaceAlt),
      sidebar: l(sidebar, other.sidebar),
      text: l(text, other.text),
      textSecondary: l(textSecondary, other.textSecondary),
      separator: l(separator, other.separator),
      accent: l(accent, other.accent),
      onAccent: l(onAccent, other.onAccent),
      paper: l(paper, other.paper),
      ink: l(ink, other.ink),
      dark: t < 0.5 ? dark : other.dark,
    );
  }
}

Color onFor(Color c) => c.computeLuminance() > 0.45 ? const Color(0xFF10150F) : Colors.white;

extension IqraContext on BuildContext {
  IqraColors get c => Theme.of(this).extension<IqraColors>()!;
}

class ThemeDef {
  const ThemeDef(this.id, this.name, this.colors);
  final String id, name;
  final IqraColors colors;
}

const _light = IqraColors(
  bg: Color(0xFFFFFAFB),
  surface: Color(0xFFF8F0F2),
  surfaceAlt: Color(0xFFF1E4E8),
  sidebar: Color(0xFFF8F0F2),
  text: Color(0xFF302329),
  textSecondary: Color(0xFF806D74),
  separator: Color(0xFFEADCE1),
  accent: Color(0xFFC58F9F),
  onAccent: Color(0xFF302329),
  paper: Color(0xFFFFFDFD),
  ink: Color(0xFF302329),
  dark: false,
);

const _dark = IqraColors(
  bg: Color(0xFF171216),
  surface: Color(0xFF241C22),
  surfaceAlt: Color(0xFF30252D),
  sidebar: Color(0xFF211920),
  text: Color(0xFFF5EAF0),
  textSecondary: Color(0xFFC2AEB8),
  separator: Color(0xFF44343E),
  accent: Color(0xFFD5A0B0),
  onAccent: Color(0xFF281A20),
  paper: Color(0xFF211A20),
  ink: Color(0xFFF5EAF0),
  dark: true,
);

const kThemes = <ThemeDef>[
  ThemeDef('rose', 'زهري مطفأ', _light),
  ThemeDef('dark', 'ليلي هادئ', _dark),
];

ThemeDef resolveTheme(String id, Brightness system) {
  final wanted = id == 'auto'
      ? (system == Brightness.dark ? 'dark' : 'rose')
      : id;
  return kThemes.firstWhere((t) => t.id == wanted, orElse: () => kThemes.first);
}

const kAccents = <(String, Color?)>[('زهري مطفأ', null)];

ThemeData buildTheme(IqraColors c) {
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: 'Inter',
    brightness: c.dark ? Brightness.dark : Brightness.light,
    colorScheme: ColorScheme.fromSeed(seedColor: c.accent, brightness: c.dark ? Brightness.dark : Brightness.light).copyWith(
      primary: c.accent,
      onPrimary: c.onAccent,
      surface: c.bg,
      onSurface: c.text,
    ),
  );
  return base.copyWith(
    scaffoldBackgroundColor: c.bg,
    canvasColor: c.bg,
    dividerColor: c.separator,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    textTheme: base.textTheme.apply(bodyColor: c.text, displayColor: c.text),
    iconTheme: IconThemeData(color: c.text),
    pageTransitionsTheme: const PageTransitionsTheme(builders: {
      TargetPlatform.android: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: IqraPageTransitions(),
      TargetPlatform.linux: IqraPageTransitions(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
    }),
    extensions: [c],
  );
}

/// Opening a page: the new page slides in a short way while it fades up, and the page beneath drifts back and dims a little.
class IqraPageTransitions extends PageTransitionsBuilder {
  const IqraPageTransitions();

  @override
  Widget buildTransitions<T>(PageRoute<T> route, BuildContext context, Animation<double> animation, Animation<double> secondaryAnimation, Widget child) {
    final enter = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
    final under = CurvedAnimation(parent: secondaryAnimation, curve: Curves.easeOutCubic, reverseCurve: Curves.easeInCubic);
    return SlideTransition(
      position: Tween(begin: const Offset(0.07, 0), end: Offset.zero).animate(enter),
      child: FadeTransition(
        opacity: enter,
        child: SlideTransition(
          position: Tween(begin: Offset.zero, end: const Offset(-0.035, 0)).animate(under),
          child: FadeTransition(opacity: Tween(begin: 1.0, end: 0.9).animate(under), child: child),
        ),
      ),
    );
  }
}
