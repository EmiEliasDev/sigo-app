import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_icon.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_pill.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_sheet.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../../../widgets/sigo_toast.dart';
import '../../onboarding/interview_page.dart';
import '../cliente_session.dart';
import '../cliente_shell.dart';
import '../sheets/siguiente_sigo_sheet.dart';

/// 07 · Mi perfil (scroll completo).
class PerfilPage extends StatelessWidget {
  const PerfilPage({super.key});

  void _retakeInterview(BuildContext context, ClienteSession session) {
    final shell = SigoTabShellScope.of(context);
    Navigator.of(context, rootNavigator: true).push(
      CupertinoPageRoute<void>(
        builder: (routeContext) => InterviewPage(
          initial: session.profile,
          onContinue: (result) {
            session.updateProfile(result);
            Navigator.of(routeContext).pop();
            shell.selectTab(ClienteTabs.go);
          },
        ),
      ),
    );
  }

  void _pickStyle(BuildContext context, ClienteSession session) {
    showSigoActionSheet(
      context: context,
      title: 'Personaliza a GO',
      message: SigoCopy.styleLabel,
      actions: [
        for (final style in SigoCopy.styles)
          SigoSheetAction(
            label: style,
            isDefault: style == session.profile.style,
            onPressed: () => session.updatePreferences(style: style),
          ),
      ],
    );
  }

  void _pickFrequency(BuildContext context, ClienteSession session) {
    showSigoActionSheet(
      context: context,
      title: SigoCopy.frequencyLabel,
      message: 'Horario preferido 08:00',
      actions: [
        for (final frequency in SigoCopy.frequencies)
          SigoSheetAction(
            label: frequency,
            isDefault: frequency == session.profile.frequency,
            onPressed: () => session.updatePreferences(frequency: frequency),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    final name = session.profile.name;

    return SigoScrollPage(
      header: const SigoLargeTitle(eyebrow: 'Tu evolución', title: 'Mi perfil'),
      children: [
        SigoCard(
          children: [
            Row(
              children: [
                SigoAvatar(name.characters.first, size: 56),
                const SizedBox(width: SigoSpace.rowGap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('$name G.', style: SigoText.title2),
                      const SizedBox(height: 6),
                      const SigoPill('Constante'),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        SigoHeroCard(
          children: [
            Text(
              'Impulsos disponibles'.toUpperCase(),
              style: SigoText.eyebrow.copyWith(color: SigoColors.onDarkMuted),
            ),
            Row(
              children: [
                const SigoIcon(
                  SigoIcons.zap,
                  size: 28,
                  color: SigoColors.lime,
                  filled: true,
                ),
                const SizedBox(width: 6),
                Text(
                  sigoFormatInt(session.impulsos),
                  style: SigoText.metric.copyWith(color: SigoColors.lime),
                ),
              ],
            ),
            Text(
              'Históricos: ${sigoFormatInt(session.impulsos + ClienteSession.historicBonus)} · Los corazones no son canjeables.',
              style: SigoText.footnote.copyWith(color: SigoColors.onDarkMuted),
            ),
            SigoButton(
              label: 'Ver descuento y renovación',
              style: SigoButtonStyle.lime,
              onPressed: () => showSiguienteSigoSheet(context, session),
            ),
          ],
        ),
        SigoCard(
          children: [
            const Text('Mi progreso', style: SigoText.headline),
            const Text(
              'Evaluaciones opcionales, desde casa o con Coach.',
              style: SigoText.subhead,
            ),
            const _ProgressGraph(),
            const Text(
              'Ejemplo de constancia, no de pérdida de peso.',
              style: SigoText.footnote,
            ),
            SigoButton(
              label: 'Registrar evaluación',
              style: SigoButtonStyle.secondary,
              onPressed: () =>
                  showSigoToast(context, 'Evaluación simulada registrada'),
            ),
          ],
        ),
        const SigoSectionHeader('Mis preferencias'),
        SigoListCard(
          children: [
            SigoListRow.chevron(
              title: 'Estilo de GO',
              subtitle: 'Personaliza a GO',
              trailingText: session.profile.style,
              onTap: () => _pickStyle(context, session),
            ),
            SigoListRow.chevron(
              title: 'Frecuencia',
              subtitle: 'Horario preferido 08:00',
              trailingText: session.profile.frequency,
              onTap: () => _pickFrequency(context, session),
            ),
            SigoListRow.chevron(
              title: 'Entrevista inicial',
              subtitle: 'Conoce a GO',
              trailingText: 'Probar',
              showDivider: false,
              onTap: () => _retakeInterview(context, session),
            ),
          ],
        ),
        const SigoSwitchRoleButton(),
      ],
    );
  }
}

/// "Graph": three bars (70 / 90 / 100 of 100 pt), top radius 8 [script].
class _ProgressGraph extends StatelessWidget {
  const _ProgressGraph();

  static const _bars = [(70.0, 'Día 1'), (90.0, 'Día 7'), (100.0, 'Día 14')];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 100,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          for (var i = 0; i < _bars.length; i++) ...[
            if (i > 0) const SizedBox(width: 12),
            Expanded(
              child: Container(
                height: _bars[i].$1,
                alignment: Alignment.bottomCenter,
                padding: const EdgeInsets.only(bottom: 6),
                decoration: const BoxDecoration(
                  color: SigoColors.graphBar,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
                ),
                child: Text(
                  _bars[i].$2,
                  style: SigoText.caption1.copyWith(color: SigoColors.forest),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
