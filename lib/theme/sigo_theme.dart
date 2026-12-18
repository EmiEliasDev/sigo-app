import 'package:cupertino_ui/cupertino_ui.dart';

/// SIGO design tokens for all 22 iOS frames.
///
/// Color hex and layout numbers are tagged [script] (literal in the Figma
/// build scripts), [pixel] (sampled from the 1x screenshots) or [demo] (from
/// the static demo CSS). Text metrics follow the iOS HIG names used in the
/// build scripts, tuned against the 393×852 screenshots.
abstract final class SigoColors {
  // brand/*
  static const forest = Color(0xFF142F27);
  static const lime = Color(0xFFD0EF9A);

  // text/*
  static const textPrimary = Color(0xFF182822);
  static const textSecondary = Color(0xFF62736A);
  static const onDark = Color(0xFFFFFFFF);
  static const onDarkMuted = Color(0xFFB8D3C2);

  /// text/link [demo] `.link`.
  static const link = Color(0xFF396B48);

  // bg/*
  static const canvas = Color(0xFFF5F6F2);
  static const surface = Color(0xFFFFFFFF);
  static const subtle = Color(0xFFEDF1E8);

  /// bg/mint [demo] + [pixel]: active tab indicator, unchecked points badge.
  static const mint = Color(0xFFE8F0DC);

  // border/*
  static const borderDefault = Color(0xFFDCE3DC);
  static const borderInput = Color(0xFFCCD7CA);

  // status/* [demo] `.pill` / `.pill.warn`.
  static const successBg = Color(0xFFE5EFDA);
  static const successFg = Color(0xFF395B27);
  static const warnBg = Color(0xFFF6E9D5);
  static const warnFg = Color(0xFF80551D);

  // accent/*
  /// accent/leaf [demo] + [pixel]: progress fill, switch track.
  static const leaf = Color(0xFF7BA551);

  /// accent/points [script] zap fill / [demo] `.points`.
  static const points = Color(0xFF51782E);

  /// Liked heart [demo].
  static const heart = Color(0xFF9C4249);

  // hero/*
  /// hero/day [pixel]: pending day tiles on the forest hero.
  static const heroDay = Color(0xFF263F38);

  /// hero/track [pixel] / [demo] `.hero .progress`.
  static const heroTrack = Color(0xFF3E6051);

  /// Mi progreso bars [script].
  static const graphBar = Color(0xFF9FBEA1);

  /// Community photo placeholder gradient [script].
  static const photoStart = Color(0xFFE5EFDA);
  static const photoEnd = Color(0xFFC4D4BD);

  /// Sheet scrim: brand/forest @ 50% [script].
  static const scrim = Color(0x80142F27);

  /// Unselected role card: white @ 8% on forest [script].
  static const roleUnselected = Color(0x14FFFFFF);
}

abstract final class SigoRadii {
  /// Week day tiles on the Inicio hero.
  static const sm = 8.0;

  /// [pixel] ≈ 12 on role cards, buttons, fields, notice.
  static const control = 12.0;

  /// [pixel] ≈ 16 on cards and list cards.
  static const card = 16.0;

  /// [pixel] ≈ 20 on forest hero cards (Inicio, Impulsos, Coach Wallet).
  static const hero = 20.0;

  /// Bottom sheet top corners [script].
  static const sheet = 20.0;

  /// Avatar corner [script].
  static const avatar = 15.0;

  /// Fully rounded chips, pills, small buttons, tab indicator.
  static const pill = 18.0;

  /// Segmented control track / selected segment [script].
  static const segment = 10.0;
  static const segmentThumb = 8.0;

  /// Chat bubble corners [script]; tail corner is 4.
  static const bubble = 18.0;
  static const bubbleTail = 4.0;
}

abstract final class SigoSpace {
  static const screen = Size(393, 852);
  static const screenPadH = 24.0;
  static const screenPadTop = 72.0;
  static const screenPadBottom = 16.0;
  static const contentGap = 28.0;
  static const brandGap = 10.0;
  static const rolesGap = 8.0;
  static const rolePadH = 16.0;
  static const rolePadV = 14.0;
  static const roleInnerGap = 12.0;
  static const footerGap = 12.0;
  static const contentH = 16.0;
  static const navPadH = 16.0;
  static const navPadBottom = 12.0;
  static const navBarHeight = 44.0;
  static const titlesPadTop = 4.0;
  static const titlesGap = 2.0;
  static const scrollPadTop = 4.0;
  static const scrollPadBottom = 20.0;
  static const scrollGap = 12.0;
  static const fieldGap = 6.0;
  static const inputHeight = 48.0;
  static const inputPadL = 14.0;
  static const inputPadR = 12.0;
  static const optionGroupGap = 6.0;
  static const optionRowHeight = 48.0;
  static const optionPadL = 16.0;
  static const optionPadR = 16.0;
  static const optionPadV = 12.0;
  static const chipGroupGap = 8.0;
  static const chipGap = 8.0;
  static const ctaPadH = 16.0;
  static const ctaPadTop = 8.0;
  static const buttonHeight = 50.0;
  static const buttonPadH = 20.0;
  static const smallButtonHeight = 32.0;
  static const smallButtonPadH = 14.0;
  static const chipHeight = 36.0;
  static const chipPadH = 14.0;
  static const noticePadH = 12.0;
  static const noticePadV = 10.0;
  static const pressedOpacity = 0.82;
  static const disabledOpacity = 0.4;

  // Cards [script].
  static const cardPad = 16.0;
  static const cardGap = 10.0;
  static const heroPad = 20.0;
  static const metricPadH = 16.0;
  static const metricPadV = 14.0;
  static const metricGap = 4.0;
  static const sectionPadTop = 8.0;

  // Rows [script].
  static const rowPadV = 12.0;
  static const rowGap = 12.0;
  static const avatarSize = 42.0;
  static const progressHeight = 8.0;
  static const segmentHeight = 36.0;
  static const segmentPad = 2.0;

  // Tab bar [script].
  static const tabItemsPadH = 8.0;
  static const tabItemsPadTop = 2.0;
  static const tabItemPadTop = 6.0;
  static const tabItemGap = 3.0;
  static const tabIndicator = Size(52, 30);

  // Bottom sheet [script].
  static const sheetPadH = 20.0;
  static const sheetHeaderPadTop = 6.0;
  static const sheetHeaderPadBottom = 8.0;
  static const sheetHeaderGap = 12.0;
  static const sheetContentPadTop = 4.0;
  static const sheetContentPadBottom = 8.0;
  static const sheetGap = 14.0;
  static const grabber = Size(36, 5);

  // Chat [script].
  static const bubbleMaxWidth = 280.0;
  static const bubblePadH = 14.0;
  static const bubblePadV = 10.0;
  static const composerPadH = 12.0;
  static const composerPadV = 8.0;
  static const composerControl = 40.0;
}

abstract final class SigoText {
  static const wordmark = TextStyle(
    fontSize: 96,
    height: 1.0,
    letterSpacing: -7,
    fontWeight: FontWeight.w900,
    color: SigoColors.lime,
  );

  /// Brand/Wordmark S: nav bar "sigo." [pixel].
  static const wordmarkSmall = TextStyle(
    fontSize: 28,
    height: 1.0,
    letterSpacing: -1.6,
    fontWeight: FontWeight.w900,
    color: SigoColors.forest,
  );

  static const largeTitle = TextStyle(
    fontSize: 34,
    height: 41 / 34,
    letterSpacing: 0.37,
    fontWeight: FontWeight.w700,
    color: SigoColors.textPrimary,
  );

  static const title1 = TextStyle(
    fontSize: 28,
    height: 34 / 28,
    letterSpacing: 0.36,
    fontWeight: FontWeight.w700,
    color: SigoColors.textPrimary,
  );

  static const title2 = TextStyle(
    fontSize: 22,
    height: 28 / 22,
    letterSpacing: 0.35,
    fontWeight: FontWeight.w700,
    color: SigoColors.textPrimary,
  );

  static const title3 = TextStyle(
    fontSize: 20,
    height: 25 / 20,
    letterSpacing: 0.38,
    fontWeight: FontWeight.w400,
    color: SigoColors.onDark,
  );

  /// SIGO/Metric: large figures (Impulsos, totals, wallet) [pixel].
  static const metric = TextStyle(
    fontSize: 32,
    height: 38 / 32,
    letterSpacing: -0.5,
    fontWeight: FontWeight.w800,
    color: SigoColors.textPrimary,
  );

  static const headline = TextStyle(
    fontSize: 17,
    height: 22 / 17,
    letterSpacing: -0.41,
    fontWeight: FontWeight.w600,
    color: SigoColors.textPrimary,
  );

  static const body = TextStyle(
    fontSize: 17,
    height: 22 / 17,
    letterSpacing: -0.41,
    fontWeight: FontWeight.w400,
    color: SigoColors.textPrimary,
  );

  static const subhead = TextStyle(
    fontSize: 15,
    height: 20 / 15,
    letterSpacing: -0.24,
    fontWeight: FontWeight.w400,
    color: SigoColors.textSecondary,
  );

  static const subheadEmph = TextStyle(
    fontSize: 15,
    height: 20 / 15,
    letterSpacing: -0.24,
    fontWeight: FontWeight.w600,
    color: SigoColors.textPrimary,
  );

  static const footnote = TextStyle(
    fontSize: 13,
    height: 18 / 13,
    letterSpacing: -0.08,
    fontWeight: FontWeight.w400,
    color: SigoColors.textSecondary,
  );

  static const footnoteEmph = TextStyle(
    fontSize: 13,
    height: 18 / 13,
    letterSpacing: -0.08,
    fontWeight: FontWeight.w600,
    color: SigoColors.textPrimary,
  );

  static const caption1 = TextStyle(
    fontSize: 12,
    height: 16 / 12,
    letterSpacing: 0,
    fontWeight: FontWeight.w400,
    color: SigoColors.onDarkMuted,
  );

  static const caption2 = TextStyle(
    fontSize: 11,
    height: 13 / 11,
    letterSpacing: 0.06,
    fontWeight: FontWeight.w400,
    color: SigoColors.textSecondary,
  );

  static const eyebrow = TextStyle(
    fontSize: 11,
    height: 13 / 11,
    letterSpacing: 1.4,
    fontWeight: FontWeight.w700,
    color: SigoColors.textSecondary,
  );
}

enum SigoRoleKind { cliente, coach, mentor, admin }

abstract final class SigoCopy {
  static const wordmark = 'sigo.';
  static const tagline = 'Cada paso cuenta.';
  static const exploreAs = 'Explorar como';
  static const continueLabel = 'Continuar';
  static const prototypeDisclaimer =
      'Prototipo de diseño v0.2 · Datos ficticios · Sin conexión a IA, WhatsApp ni pagos.';

  static const interviewEyebrow = 'Registro de ejemplo';
  static const interviewTitle = 'Conoce a GO';
  static const interviewSubtitle =
      'Registro de ejemplo para un reto de 21 días.';
  static const sampleNameLabel = 'Nombre de muestra';
  static const sampleNameValue = 'María';
  static const objectiveLabel = 'Objetivo';
  static const styleLabel = 'Estilo elegido por ti';
  static const frequencyLabel = 'Frecuencia';
  static const privacyNotice =
      'No introduzcas datos médicos ni reales. La entrevista completa se implementará con consentimiento y filtros de seguridad.';
  static const continueInterview = 'Continuar entrevista';

  /// Not in the Figma frames: returns from any role shell to 01.
  static const switchRole = 'Cambiar rol';
  static const close = 'Cerrar';
  static const cancel = 'Cancelar';

  static const roles = <SigoRole>[
    SigoRole(
      kind: SigoRoleKind.cliente,
      title: 'Cliente',
      subtitle: 'Reto SIGO 21 con GO',
    ),
    SigoRole(
      kind: SigoRoleKind.coach,
      title: 'Coach',
      subtitle: 'Coach Center',
    ),
    SigoRole(
      kind: SigoRoleKind.mentor,
      title: 'Mentor',
      subtitle: 'Mentor Center',
    ),
    SigoRole(
      kind: SigoRoleKind.admin,
      title: 'Master Admin',
      subtitle: 'Vista general de la plataforma',
    ),
  ];

  static const objectives = <String>[
    'Mejorar hábitos',
    'Tener más energía',
    'Mejorar condición física',
  ];

  static const styles = <String>[
    'Comprensivo',
    'Motivador',
    'Disciplinado',
    'Educativo',
  ];

  static const frequencies = <String>['Ligero', 'Moderado', 'Intensivo'];
}

class SigoRole {
  const SigoRole({
    required this.kind,
    required this.title,
    required this.subtitle,
  });

  final SigoRoleKind kind;
  final String title;
  final String subtitle;
}

/// Formats an integer with es-MX thousands separators (1880 → "1,880").
String sigoFormatInt(int value) {
  final digits = value.abs().toString();
  final buffer = StringBuffer(value < 0 ? '-' : '');
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(',');
    buffer.write(digits[i]);
  }
  return buffer.toString();
}
