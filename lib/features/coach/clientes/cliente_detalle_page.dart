import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_pill.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../coach_data.dart';
import '../coach_shell.dart';

/// 12 · Cliente asignado — detalle.
class ClienteDetallePage extends StatelessWidget {
  const ClienteDetallePage({super.key, required this.client});

  final CoachClient client;

  @override
  Widget build(BuildContext context) {
    return SigoScrollPage(
      pinnedHeader: const SigoInlineNavBar(
        backLabel: 'Clientes',
        title: 'Cliente asignado',
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: SigoGap(
            gap: 6,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SigoAvatar(client.initials, size: 64),
              Text(client.name, style: SigoText.title2),
              Text(client.day, style: SigoText.subhead),
              SigoPill(client.status, tone: SigoPillTone.warn),
            ],
          ),
        ),
        SigoCard(
          children: [
            Text(
              'Constancia registrada'.toUpperCase(),
              style: SigoText.eyebrow,
            ),
            Text('${client.consistency}%', style: SigoText.metric),
            SigoProgressBar(value: client.consistency / 100),
            const Text(
              'Información ficticia y autorizada en el escenario.',
              style: SigoText.footnote,
            ),
          ],
        ),
        const SigoCard(
          children: [
            Text('Resumen de GO', style: SigoText.headline),
            Text(
              'El cliente reporta dificultades con sus horarios. Se recomienda preguntar si necesita adaptar su plan.',
              style: SigoText.body,
            ),
            Text(
              'No se muestran conversaciones privadas.',
              style: SigoText.footnote,
            ),
          ],
        ),
        SigoButton(
          label: 'Gestionar apoyo',
          onPressed: () =>
              SigoTabShellScope.of(context).selectTab(CoachTabs.agenda),
        ),
      ],
    );
  }
}
