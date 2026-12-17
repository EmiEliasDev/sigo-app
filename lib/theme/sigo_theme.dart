import 'package:cupertino_ui/cupertino_ui.dart';

/// SIGO design tokens for frames 01–02.
///
/// Color hex and layout numbers tagged [script] or [pixel] in the iOS handoff.
/// Text metrics were NOT READ from Figma; sizes follow iOS HIG names used in
/// the build scripts, tuned against the 393×852 screenshots.
abstract final class SigoColors {
  static const forest = Color(0xFF142F27);
  static const lime = Color(0xFFD0EF9A);
  static const textPrimary = Color(0xFF182822);
  static const textSecondary = Color(0xFF62736A);
  static const onDark = Color(0xFFFFFFFF);
  static const onDarkMuted = Color(0xFFB8D3C2);
  static const canvas = Color(0xFFF5F6F2);
  static const surface = Color(0xFFFFFFFF);
  static const subtle = Color(0xFFEDF1E8);
  static const borderDefault = Color(0xFFDCE3DC);
  static const borderInput = Color(0xFFCCD7CA);

  /// Unselected role card: white @ 8% on forest [script].
  static const roleUnselected = Color(0x14FFFFFF);
}

abstract final class SigoRadii {
  /// [pixel] ≈ 12 on role cards, buttons, fields, notice.
  static const control = 12.0;

  /// [pixel] ≈ 16 on the Objetivo list card.
  static const card = 16.0;

  /// Fully rounded chips (height 36).
  static const pill = 18.0;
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
  static const chipHeight = 36.0;
  static const chipPadH = 14.0;
  static const noticePadH = 12.0;
  static const noticePadV = 10.0;
  static const pressedOpacity = 0.82;
}

abstract final class SigoText {
  static const wordmark = TextStyle(
    fontSize: 96,
    height: 1.0,
    letterSpacing: -7,
    fontWeight: FontWeight.w900,
    color: SigoColors.lime,
  );

  static const largeTitle = TextStyle(
    fontSize: 34,
    height: 41 / 34,
    letterSpacing: 0.37,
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

  static const eyebrow = TextStyle(
    fontSize: 11,
    height: 13 / 11,
    letterSpacing: 1.4,
    fontWeight: FontWeight.w700,
    color: SigoColors.textSecondary,
  );
}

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

  static const roles = <SigoRole>[
    SigoRole(title: 'Cliente', subtitle: 'Reto SIGO 21 con GO'),
    SigoRole(title: 'Coach', subtitle: 'Coach Center'),
    SigoRole(title: 'Mentor', subtitle: 'Mentor Center'),
    SigoRole(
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
  const SigoRole({required this.title, required this.subtitle});

  final String title;
  final String subtitle;
}
