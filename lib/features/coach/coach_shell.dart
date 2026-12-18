import 'package:cupertino_ui/cupertino_ui.dart';

import '../../widgets/sigo_icon.dart';
import '../../widgets/sigo_tab_shell.dart';
import 'agenda/agenda_page.dart';
import 'clientes/cliente_detalle_page.dart';
import 'clientes/mis_clientes_page.dart';
import 'coach_data.dart';
import 'gestion/gestion_page.dart';
import 'panel/coach_center_page.dart';

abstract final class CoachTabs {
  static const panel = 0;
  static const clientes = 1;
  static const agenda = 2;
  static const gestion = 3;

  /// Opens 12 · Cliente asignado inside the Clientes tab.
  static void openClient(BuildContext context, CoachClient client) {
    SigoTabShellScope.of(context).pushInTab(
      clientes,
      CupertinoPageRoute<void>(
        builder: (_) => ClienteDetallePage(client: client),
      ),
    );
  }
}

/// Coach role: Panel · Clientes · Agenda · Gestión [script TABS].
class CoachShell extends StatelessWidget {
  const CoachShell({super.key});

  @override
  Widget build(BuildContext context) {
    return SigoTabShell(
      tabs: [
        SigoTab(
          label: 'Panel',
          icon: SigoIcons.grid,
          builder: (_) => const CoachCenterPage(),
        ),
        SigoTab(
          label: 'Clientes',
          icon: SigoIcons.users,
          builder: (_) => const MisClientesPage(),
        ),
        SigoTab(
          label: 'Agenda',
          icon: SigoIcons.calendar,
          builder: (_) => const AgendaPage(),
        ),
        SigoTab(
          label: 'Gestión',
          icon: SigoIcons.briefcase,
          builder: (_) => const GestionPage(),
        ),
      ],
    );
  }
}
