import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_sheet.dart';
import '../../../widgets/sigo_toast.dart';
import '../cliente_session.dart';

/// 09 · Sheet — Tu siguiente SIGO 21.
Future<void> showSiguienteSigoSheet(
  BuildContext context,
  ClienteSession session,
) {
  return showSigoSheet<void>(
    context: context,
    title: 'Tu siguiente SIGO 21',
    builder: (_) => _SiguienteSigoContent(session: session),
  );
}

class _SiguienteSigoContent extends StatelessWidget {
  const _SiguienteSigoContent({required this.session});

  final ClienteSession session;

  static const _fullPrice = 1900;
  static const _discount = 100;

  void _submit(BuildContext context) {
    session.requestRenewal();
    final rootContext = Navigator.of(context, rootNavigator: true).context;
    Navigator.of(context).pop();
    showSigoToast(rootContext, 'Solicitud simulada enviada al Coach');
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: session,
      builder: (context, _) {
        final redeem = session.redeemImpulsos;
        final total = redeem ? _fullPrice - _discount : _fullPrice;
        return SigoSheetContent(
          children: [
            const Text(
              'Paquete Continuidad 21 · configurado por el Coach',
              style: SigoText.subhead,
            ),
            SigoCard(
              gap: 4,
              children: [
                Text('Total'.toUpperCase(), style: SigoText.eyebrow),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text('\$${sigoFormatInt(total)}', style: SigoText.metric),
                    const SizedBox(width: 6),
                    Text(
                      'MXN',
                      style: SigoText.headline.copyWith(
                        color: SigoColors.textSecondary,
                      ),
                    ),
                  ],
                ),
                if (redeem)
                  Text(
                    '\$${sigoFormatInt(_fullPrice)} sin canje',
                    style: SigoText.footnote,
                  ),
              ],
            ),
            SigoCard(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Canjear 1,000 Impulsos por \$100',
                            style: SigoText.headline,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Disponibles: ${sigoFormatInt(session.impulsos)} ⚡',
                            style: SigoText.footnote,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: SigoSpace.rowGap),
                    CupertinoSwitch(
                      value: redeem,
                      activeTrackColor: SigoColors.leaf,
                      inactiveTrackColor: SigoColors.borderDefault,
                      onChanged: session.setRedeem,
                    ),
                  ],
                ),
              ],
            ),
            const Text(
              'Precio ficticio. No se cobra ni se descuentan puntos realmente.',
              style: SigoText.footnote,
            ),
            SigoButton(
              label: session.renewalRequested
                  ? 'Solicitud registrada'
                  : 'Solicitar renovación',
              onPressed: session.renewalRequested
                  ? null
                  : () => _submit(context),
            ),
          ],
        );
      },
    );
  }
}
