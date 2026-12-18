import 'package:cupertino_ui/cupertino_ui.dart';

import '../../widgets/sigo_icon.dart';
import '../../widgets/sigo_tab_shell.dart';
import 'formacion/mentor_formacion_page.dart';
import 'organizacion/mi_organizacion_page.dart';
import 'panel/mentor_center_page.dart';

abstract final class MentorTabs {
  static const panel = 0;
  static const equipo = 1;
  static const formacion = 2;
}

/// Mentor role: Panel · Equipo · Formación [script TABS].
class MentorShell extends StatelessWidget {
  const MentorShell({super.key});

  @override
  Widget build(BuildContext context) {
    return SigoTabShell(
      tabs: [
        SigoTab(
          label: 'Panel',
          icon: SigoIcons.grid,
          builder: (_) => const MentorCenterPage(),
        ),
        SigoTab(
          label: 'Equipo',
          icon: SigoIcons.users,
          builder: (_) => const MiOrganizacionPage(),
        ),
        SigoTab(
          label: 'Formación',
          icon: SigoIcons.academy,
          builder: (_) => const MentorFormacionPage(),
        ),
      ],
    );
  }
}
