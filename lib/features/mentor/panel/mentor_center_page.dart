import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../mentor_shell.dart';

/// 15 · Mentor Center.
class MentorCenterPage extends StatelessWidget {
  const MentorCenterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = SigoTabShellScope.of(context);
    void openTeam() => shell.selectTab(MentorTabs.equipo);

    return SigoScrollPage(
      header: SigoLargeTitle(
        showWordmark: true,
        showBell: true,
        onWordmarkTap: () => SigoNavigator.confirmSwitchRole(context),
        eyebrow: 'SIGO Mentor',
        title: 'Mentor Center',
        subtitle: 'Vista conceptual de la fase de expansión.',
      ),
      children: [
        SigoMetricGrid(
          tiles: [
            SigoMetricTile(
              label: 'Coaches directos',
              value: '12',
              caption: 'Equipo propio',
              onTap: openTeam,
            ),
            SigoMetricTile(
              label: 'Organización',
              value: '46',
              caption: 'Coaches vinculados',
              onTap: openTeam,
            ),
            SigoMetricTile(
              label: 'Clientes activos',
              value: '840',
              caption: 'Datos agregados',
              onTap: openTeam,
            ),
            SigoMetricTile(
              label: 'Retención',
              value: '76%',
              caption: 'Ejemplo mensual',
              onTap: openTeam,
            ),
          ],
        ),
        SigoCard(
          children: [
            const Text('GO para Mentores', style: SigoText.headline),
            const Text(
              'El equipo B tiene menor renovación registrada. Revisa con sus Coaches si necesitan apoyo en seguimiento.',
              style: SigoText.body,
            ),
            const Text(
              'Sin acceso a conversaciones o información de salud de clientes indirectos.',
              style: SigoText.footnote,
            ),
            SigoButton(
              label: 'Ver formación',
              style: SigoButtonStyle.secondary,
              onPressed: () => shell.selectTab(MentorTabs.formacion),
            ),
          ],
        ),
      ],
    );
  }
}
