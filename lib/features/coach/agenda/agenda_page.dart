import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_sheet.dart';
import '../../../widgets/sigo_text_field.dart';
import '../../../widgets/sigo_toast.dart';

class _Request {
  _Request(this.name, this.initials, this.slot, this.reason);

  final String name;
  final String initials;
  String slot;
  final String reason;
}

/// 13 · Agenda.
class AgendaPage extends StatefulWidget {
  const AgendaPage({super.key});

  @override
  State<AgendaPage> createState() => _AgendaPageState();
}

class _AgendaPageState extends State<AgendaPage> {
  static const _slots = ['Mañana 10:00', 'Mañana 13:30', 'Mañana 17:00'];

  final _requests = [
    _Request('María González', 'MG', 'Mañana · 10:00', 'Seguimiento'),
    _Request('Carlos Ramírez', 'CR', 'Mañana · 13:30', 'Apoyo'),
  ];

  /// Minutes since midnight.
  int _start = 9 * 60;
  int _end = 18 * 60;

  String _format(int minutes) =>
      '${(minutes ~/ 60).toString().padLeft(2, '0')}:${(minutes % 60).toString().padLeft(2, '0')}';

  void _manage(_Request request) {
    showSigoActionSheet(
      context: context,
      title: 'Gestionar cita',
      message: '${request.name} · Nuevo horario',
      actions: [
        for (final slot in _slots)
          SigoSheetAction(
            label: slot,
            onPressed: () {
              setState(() => request.slot = slot.replaceFirst(' ', ' · '));
              showSigoToast(context, 'Cita actualizada en la demo');
            },
          ),
        SigoSheetAction(
          label: 'Cancelar cita',
          destructive: true,
          onPressed: () {
            setState(() => _requests.remove(request));
            showSigoToast(context, 'Cancelación simulada');
          },
        ),
      ],
    );
  }

  void _pickTime({required bool start}) {
    final initial = start ? _start : _end;
    showCupertinoModalPopup<void>(
      context: context,
      builder: (popupContext) => Container(
        height: 260,
        color: SigoColors.surface,
        child: SafeArea(
          top: false,
          child: CupertinoDatePicker(
            mode: CupertinoDatePickerMode.time,
            use24hFormat: true,
            minuteInterval: 30,
            initialDateTime: DateTime(2026, 1, 1, initial ~/ 60, initial % 60),
            onDateTimeChanged: (value) => setState(() {
              final time = value.hour * 60 + value.minute;
              if (start) {
                _start = time;
              } else {
                _end = time;
              }
            }),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'Coach Center',
        title: 'Agenda',
        subtitle: 'Atención humana cuando el cliente la solicita.',
      ),
      children: [
        const SigoSectionHeader('Solicitudes pendientes'),
        if (_requests.isEmpty)
          const SigoCard(
            children: [
              Text('Sin solicitudes pendientes.', style: SigoText.subhead),
            ],
          )
        else
          SigoListCard(
            children: [
              for (var i = 0; i < _requests.length; i++)
                SigoListRow(
                  title: _requests[i].name,
                  subtitle: '${_requests[i].slot} · ${_requests[i].reason}',
                  avatar: _requests[i].initials,
                  showDivider: i < _requests.length - 1,
                  action: SigoSmallButton(
                    label: 'Gestionar',
                    onPressed: () => _manage(_requests[i]),
                  ),
                ),
            ],
          ),
        const SigoSectionHeader('Disponibilidad'),
        SigoCard(
          children: [
            Row(
              children: [
                Expanded(
                  child: SigoPickerField(
                    label: 'Inicio',
                    value: _format(_start),
                    showChevron: false,
                    onTap: () => _pickTime(start: true),
                  ),
                ),
                const SizedBox(width: SigoSpace.rowGap),
                Expanded(
                  child: SigoPickerField(
                    label: 'Fin',
                    value: _format(_end),
                    showChevron: false,
                    onTap: () => _pickTime(start: false),
                  ),
                ),
              ],
            ),
            SigoButton(
              label: 'Guardar disponibilidad',
              style: SigoButtonStyle.secondary,
              onPressed: () =>
                  showSigoToast(context, 'Disponibilidad simulada guardada'),
            ),
          ],
        ),
      ],
    );
  }
}
