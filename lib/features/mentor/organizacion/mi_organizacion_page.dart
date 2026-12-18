import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_toast.dart';

/// 16 · Mi organización.
class MiOrganizacionPage extends StatelessWidget {
  const MiOrganizacionPage({super.key});

  static const _teams = [
    ('Equipo A', 240, 78),
    ('Equipo B', 180, 65),
    ('Equipo C', 150, 81),
  ];

  @override
  Widget build(BuildContext context) {
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'SIGO Mentor',
        title: 'Mi organización',
        subtitle: 'Métricas agregadas, sin expedientes indirectos.',
      ),
      children: [
        SigoListCard(
          children: [
            for (var i = 0; i < _teams.length; i++)
              SigoListRow.chevron(
                title: _teams[i].$1,
                subtitle:
                    '${_teams[i].$2} clientes · renovación ${_teams[i].$3}%',
                showDivider: i < _teams.length - 1,
                onTap: () =>
                    showSigoToast(context, 'Estadísticas agregadas de ejemplo'),
              ),
          ],
        ),
      ],
    );
  }
}
