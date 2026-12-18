import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_toast.dart';

/// 19 · Mentor — Formación.
class MentorFormacionPage extends StatelessWidget {
  const MentorFormacionPage({super.key});

  @override
  Widget build(BuildContext context) {
    void pending() =>
        showSigoToast(context, 'Contenido pendiente de producción');

    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'SIGO Academy',
        title: 'Formación de Coaches',
      ),
      children: [
        SigoListCard(
          children: [
            SigoListRow(
              title: 'Entrevista motivacional',
              subtitle: 'Módulo de formación',
              action: SigoSmallButton(label: 'Ver', onPressed: pending),
            ),
            SigoListRow.chevron(
              title: 'Privacidad y conducta',
              subtitle: 'Formación obligatoria',
              trailingText: null,
              onTap: pending,
            ),
            SigoListRow.chevron(
              title: 'Acompañamiento responsable',
              subtitle: 'No sustituye atención profesional',
              trailingText: null,
              showDivider: false,
              onTap: pending,
            ),
          ],
        ),
        const SigoSwitchRoleButton(),
      ],
    );
  }
}
