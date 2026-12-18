import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../../../widgets/sigo_toast.dart';
import '../coach_data.dart';
import '../coach_shell.dart';

/// 10 · Coach Center (scroll completo).
class CoachCenterPage extends StatelessWidget {
  const CoachCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = SigoTabShellScope.of(context);

    return SigoScrollPage(
      header: SigoLargeTitle(
        showWordmark: true,
        showBell: true,
        onWordmarkTap: () => SigoNavigator.confirmSwitchRole(context),
        eyebrow: 'SIGO Coach',
        title: 'Coach Center',
        subtitle: 'Tu acompañamiento hace la diferencia.',
      ),
      children: [
        SigoMetricGrid(
          tiles: [
            SigoMetricTile(
              label: 'Clientes activos',
              value: '48',
              caption: 'Asignados a ti',
              onTap: () => shell.selectTab(CoachTabs.clientes),
            ),
            SigoMetricTile(
              label: 'Necesitan atención',
              value: '8',
              caption: 'Prioridades autorizadas',
              onTap: () => shell.selectTab(CoachTabs.clientes),
            ),
            SigoMetricTile(
              label: 'Citas pendientes',
              value: '3',
              caption: 'Solicitudes de apoyo',
              onTap: () => shell.selectTab(CoachTabs.agenda),
            ),
            SigoMetricTile(
              label: 'Renovaciones',
              value: '12',
              caption: 'Próximos 7 días',
              onTap: () => shell.selectTab(CoachTabs.gestion),
            ),
          ],
        ),
        const SigoSectionHeader('Prioridades de hoy'),
        SigoListCard(
          children: [
            for (var i = 0; i < coachClients.length; i++)
              SigoListRow.chevron(
                title: coachClients[i].name,
                subtitle: coachClients[i].status,
                avatar: coachClients[i].initials,
                showDivider: i < coachClients.length - 1,
                onTap: () => CoachTabs.openClient(context, coachClients[i]),
              ),
          ],
        ),
        SigoCard(
          children: [
            const Text('Resumen por WhatsApp', style: SigoText.headline),
            Text(
              '48 clientes activos · 8 necesitan atención · 3 citas pendientes.',
              style: SigoText.subhead.copyWith(color: SigoColors.textPrimary),
            ),
            const Text(
              'El mensaje solo mostrará información general, sin datos sensibles.',
              style: SigoText.footnote,
            ),
            SigoButton(
              label: 'Vista previa',
              style: SigoButtonStyle.secondary,
              onPressed: () => showSigoToast(
                context,
                'Resumen simulado, no enviado por WhatsApp',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
