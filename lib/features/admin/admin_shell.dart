import 'package:cupertino_ui/cupertino_ui.dart';

import '../../widgets/sigo_icon.dart';
import '../../widgets/sigo_tab_shell.dart';
import 'admin_session.dart';
import 'aprobaciones/aprobaciones_page.dart';
import 'configuracion/configuracion_page.dart';
import 'panel/admin_panel_page.dart';

abstract final class AdminTabs {
  static const panel = 0;
  static const aprobaciones = 1;
  static const configuracion = 2;
}

/// Master Admin role: Panel · Aprobaciones · Configuración [script TABS].
class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  final _session = AdminSession();

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AdminScope(
      session: _session,
      child: SigoTabShell(
        tabs: [
          SigoTab(
            label: 'Panel',
            icon: SigoIcons.grid,
            builder: (_) => const AdminPanelPage(),
          ),
          SigoTab(
            label: 'Aprobaciones',
            icon: SigoIcons.shield,
            builder: (_) => const AprobacionesPage(),
          ),
          SigoTab(
            label: 'Configuración',
            icon: SigoIcons.sliders,
            builder: (_) => const ConfiguracionPage(),
          ),
        ],
      ),
    );
  }
}
