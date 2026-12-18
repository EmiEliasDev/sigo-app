import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../../../widgets/sigo_toast.dart';
import '../admin_session.dart';
import '../admin_shell.dart';

/// 17 · Master Admin — Panel.
class AdminPanelPage extends StatelessWidget {
  const AdminPanelPage({super.key});

  @override
  Widget build(BuildContext context) {
    final shell = SigoTabShellScope.of(context);
    final session = AdminScope.of(context);
    void planned() =>
        showSigoToast(context, 'Configuración prevista para implementación');

    return SigoScrollPage(
      header: SigoLargeTitle(
        showWordmark: true,
        showBell: true,
        onWordmarkTap: () => SigoNavigator.confirmSwitchRole(context),
        eyebrow: 'SIGO',
        title: 'Master Admin',
        subtitle: 'Vista general de la plataforma.',
      ),
      children: [
        SigoMetricGrid(
          tiles: [
            const SigoMetricTile(
              label: 'Clientes activos',
              value: '2,450',
              caption: 'Todas las organizaciones',
            ),
            const SigoMetricTile(
              label: 'Coaches',
              value: '128',
              caption: 'Autorizados',
            ),
            const SigoMetricTile(
              label: 'Retención',
              value: '72%',
              caption: 'Indicador ficticio',
            ),
            SigoMetricTile(
              label: 'Aprobaciones',
              value: '${session.pendingCount}',
              caption: 'Pendientes',
              onTap: () => shell.selectTab(AdminTabs.aprobaciones),
            ),
          ],
        ),
        const SigoSectionHeader('Operación'),
        SigoListCard(
          children: [
            SigoListRow(
              title: 'Nuevos Coaches',
              subtitle: 'Solicitudes y excepciones',
              action: SigoSmallButton(
                label: 'Revisar',
                onPressed: () => shell.selectTab(AdminTabs.aprobaciones),
              ),
            ),
            SigoListRow(
              title: 'Impulsos y créditos',
              subtitle: 'Reglas y precios',
              action: SigoSmallButton(
                label: 'Abrir',
                onPressed: () => shell.selectTab(AdminTabs.configuracion),
              ),
            ),
            SigoListRow.chevron(
              title: 'Organizaciones',
              subtitle: 'Separación de datos y roles',
              trailingText: null,
              onTap: planned,
            ),
            SigoListRow.chevron(
              title: 'Moderación',
              subtitle: 'Gestión de reportes · prevista',
              trailingText: null,
              showDivider: false,
              onTap: planned,
            ),
          ],
        ),
      ],
    );
  }
}
