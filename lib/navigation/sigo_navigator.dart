import 'package:cupertino_ui/cupertino_ui.dart';

import '../features/admin/admin_shell.dart';
import '../features/cliente/cliente_shell.dart';
import '../features/coach/coach_shell.dart';
import '../features/mentor/mentor_shell.dart';
import '../features/onboarding/interview_page.dart';
import '../features/onboarding/interview_result.dart';
import '../theme/sigo_theme.dart';
import '../widgets/sigo_button.dart';
import '../widgets/sigo_sheet.dart';

/// App-level flow: 01 Bienvenida stays at the root of the navigator and every
/// role shell sits directly above it, so "Cambiar rol" is a pop to the root.
abstract final class SigoNavigator {
  /// 01 → 02 for Cliente; 01 → role shell (10 / 15 / 17) otherwise.
  static void openRole(BuildContext context, SigoRoleKind kind) {
    final navigator = Navigator.of(context, rootNavigator: true);
    switch (kind) {
      case SigoRoleKind.cliente:
        navigator.push(
          CupertinoPageRoute<void>(builder: (_) => const InterviewPage()),
        );
      case SigoRoleKind.coach:
        navigator.push(_shellRoute(const CoachShell()));
      case SigoRoleKind.mentor:
        navigator.push(_shellRoute(const MentorShell()));
      case SigoRoleKind.admin:
        navigator.push(_shellRoute(const AdminShell()));
    }
  }

  /// 02 "Continuar entrevista" → Cliente shell on 03 Inicio.
  static void enterCliente(BuildContext context, InterviewResult profile) {
    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
      _shellRoute(ClienteShell(profile: profile)),
      (route) => route.isFirst,
    );
  }

  /// Returns to 01 Bienvenida from any role.
  static void switchRole(BuildContext context) {
    Navigator.of(context, rootNavigator: true).popUntil((r) => r.isFirst);
  }

  /// Wordmark tap on the role home screens.
  static void confirmSwitchRole(BuildContext context) {
    showSigoActionSheet(
      context: context,
      title: SigoCopy.wordmark,
      message: SigoCopy.prototypeDisclaimer,
      actions: [
        SigoSheetAction(
          label: SigoCopy.switchRole,
          isDefault: true,
          onPressed: () => switchRole(context),
        ),
      ],
    );
  }

  static Route<void> _shellRoute(Widget shell) {
    return PageRouteBuilder<void>(
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (_, _, _) => shell,
      transitionsBuilder: (_, animation, _, child) => FadeTransition(
        opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
        child: child,
      ),
    );
  }
}

/// Plain "Cambiar rol" button placed at the end of each role's last tab.
class SigoSwitchRoleButton extends StatelessWidget {
  const SigoSwitchRoleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SigoButton(
      label: SigoCopy.switchRole,
      style: SigoButtonStyle.plain,
      onPressed: () => SigoNavigator.switchRole(context),
    );
  }
}
