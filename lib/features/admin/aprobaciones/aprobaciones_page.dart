import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_pill.dart';
import '../../../widgets/sigo_sheet.dart';
import '../../../widgets/sigo_toast.dart';
import '../admin_session.dart';

/// 18 · Aprobaciones.
class AprobacionesPage extends StatelessWidget {
  const AprobacionesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final session = AdminScope.of(context);
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'Master Admin',
        title: 'Aprobaciones',
        subtitle: 'Doble autorización y requisitos no dispensables.',
      ),
      children: [
        for (final approval in session.approvals)
          _ApprovalCard(approval: approval, session: session),
      ],
    );
  }
}

class _ApprovalCard extends StatelessWidget {
  const _ApprovalCard({required this.approval, required this.session});

  final Approval approval;
  final AdminSession session;

  void _review(BuildContext context) {
    showSigoActionSheet(
      context: context,
      title: 'Revisar candidato',
      message: approval.note,
      actions: [
        SigoSheetAction(
          label: 'Aprobar',
          isDefault: true,
          onPressed: () {
            session.setStatus(approval, ApprovalStatus.aprobado);
            showSigoToast(context, 'Aprobación simulada registrada');
          },
        ),
        SigoSheetAction(
          label: 'Rechazar',
          destructive: true,
          onPressed: () {
            session.setStatus(approval, ApprovalStatus.rechazado);
            showSigoToast(context, 'Rechazo simulado registrado');
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final (label, tone) = switch (approval.status) {
      ApprovalStatus.pendiente => ('Pendiente', SigoPillTone.warn),
      ApprovalStatus.aprobado => ('Aprobado', SigoPillTone.success),
      ApprovalStatus.rechazado => ('Rechazado', SigoPillTone.warn),
    };
    final pending = approval.status == ApprovalStatus.pendiente;

    return SigoCard(
      children: [
        Row(
          children: [
            Expanded(child: Text(approval.name, style: SigoText.headline)),
            const SizedBox(width: SigoSpace.rowGap),
            SigoPill(label, tone: tone),
          ],
        ),
        Text(approval.note, style: SigoText.subhead),
        if (pending)
          SigoButton(
            label: 'Revisar',
            style: SigoButtonStyle.secondary,
            onPressed: () => _review(context),
          )
        else
          SigoButton(
            label: 'Deshacer',
            style: SigoButtonStyle.plain,
            onPressed: () =>
                session.setStatus(approval, ApprovalStatus.pendiente),
          ),
      ],
    );
  }
}
