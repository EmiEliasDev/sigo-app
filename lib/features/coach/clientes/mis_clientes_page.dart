import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_toast.dart';
import '../coach_data.dart';
import 'cliente_detalle_page.dart';

/// 11 · Mis clientes.
class MisClientesPage extends StatelessWidget {
  const MisClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'Coach Center',
        title: 'Mis clientes',
        subtitle: 'Solo clientes asignados.',
      ),
      children: [
        SigoListCard(
          children: [
            for (var i = 0; i < coachClients.length; i++)
              SigoListRow.chevron(
                title: coachClients[i].name,
                subtitle: '${coachClients[i].day} · ${coachClients[i].status}',
                avatar: coachClients[i].initials,
                showDivider: i < coachClients.length - 1,
                onTap: () => Navigator.of(context).push(
                  CupertinoPageRoute<void>(
                    builder: (_) => ClienteDetallePage(client: coachClients[i]),
                  ),
                ),
              ),
          ],
        ),
        SigoButton(
          label: 'Invitar cliente',
          onPressed: () =>
              showSigoToast(context, 'Invitación de ejemplo generada'),
        ),
      ],
    );
  }
}
