import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_segmented_control.dart';
import '../../../widgets/sigo_sheet.dart';
import '../../../widgets/sigo_toast.dart';
import '../cliente_session.dart';

/// 08 · Sheet — Solicitar cita.
Future<void> showSolicitarCitaSheet(
  BuildContext context,
  ClienteSession session,
) {
  return showSigoSheet<void>(
    context: context,
    title: 'Solicitar cita',
    builder: (_) => _SolicitarCitaContent(session: session),
  );
}

class _SolicitarCitaContent extends StatefulWidget {
  const _SolicitarCitaContent({required this.session});

  final ClienteSession session;

  @override
  State<_SolicitarCitaContent> createState() => _SolicitarCitaContentState();
}

class _SolicitarCitaContentState extends State<_SolicitarCitaContent> {
  static const _slots = ['Mañana 10:00', 'Mañana 13:30', 'Mañana 17:00'];
  static const _modes = ['WhatsApp', 'Videollamada', 'Presencial'];

  int _slot = 0;
  int _mode = 0;

  void _submit() {
    widget.session.requestAppointment();
    final rootContext = Navigator.of(context, rootNavigator: true).context;
    Navigator.of(context).pop();
    showSigoToast(rootContext, 'Solicitud simulada registrada');
  }

  @override
  Widget build(BuildContext context) {
    return SigoSheetContent(
      children: [
        const Text(
          'Horarios ficticios de tu Coach · 15 minutos',
          style: SigoText.subhead,
        ),
        const Text('Horario', style: SigoText.footnoteEmph),
        SigoListCard(
          children: [
            for (var i = 0; i < _slots.length; i++)
              SigoOptionRow(
                label: _slots[i],
                selected: i == _slot,
                showDivider: i < _slots.length - 1,
                onTap: () => setState(() => _slot = i),
              ),
          ],
        ),
        const Text('Modalidad', style: SigoText.footnoteEmph),
        SigoSegmentedControl(
          segments: _modes,
          selectedIndex: _mode,
          onChanged: (i) => setState(() => _mode = i),
        ),
        SigoButton(label: 'Enviar solicitud', onPressed: _submit),
      ],
    );
  }
}
