import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_toast.dart';

/// 14 · Gestión (scroll completo).
class GestionPage extends StatefulWidget {
  const GestionPage({super.key});

  @override
  State<GestionPage> createState() => _GestionPageState();
}

class _GestionPageState extends State<GestionPage> {
  int _credits = 12;

  void _toast(String message) => showSigoToast(context, message);

  @override
  Widget build(BuildContext context) {
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'Coach Center',
        title: 'Gestión',
        subtitle: 'Paquetes, créditos y renovaciones.',
      ),
      children: [
        SigoHeroCard(
          children: [
            Text(
              'Coach Wallet'.toUpperCase(),
              style: SigoText.eyebrow.copyWith(color: SigoColors.onDarkMuted),
            ),
            Text(
              '$_credits créditos',
              style: SigoText.metric.copyWith(color: SigoColors.lime),
            ),
            Text(
              '1 crédito = 21 días · precio ilustrativo \$49 MXN.',
              style: SigoText.footnote.copyWith(color: SigoColors.onDarkMuted),
            ),
            SigoButton(
              label: 'Simular recarga',
              style: SigoButtonStyle.lime,
              onPressed: () {
                setState(() => _credits += 5);
                _toast('5 créditos de prueba agregados');
              },
            ),
          ],
        ),
        const SigoSectionHeader('Renovaciones'),
        const SigoCard(
          children: [
            Text(
              'Sin solicitudes nuevas en la demostración.',
              style: SigoText.subhead,
            ),
          ],
        ),
        const SigoSectionHeader('Mis paquetes'),
        SigoListCard(
          children: [
            SigoListRow.chevron(
              title: 'Continuidad 21',
              subtitle: '\$1,900 MXN · ejemplo',
              trailingText: null,
              showDivider: false,
              onTap: () => _toast('Configuración simulada guardada'),
            ),
          ],
        ),
        SigoButton(
          label: 'Configurar paquete',
          style: SigoButtonStyle.secondary,
          onPressed: () => _toast('Configuración simulada guardada'),
        ),
        SigoButton(
          label: 'Crear reto grupal',
          style: SigoButtonStyle.secondary,
          onPressed: () => _toast('Reto grupal simulado creado'),
        ),
        SigoButton(
          label: 'Invitar cliente',
          onPressed: () => _toast('Invitación de ejemplo generada'),
        ),
        const SigoSectionHeader('Desarrollo de Coaches'),
        SigoCard(
          children: [
            Text(
              'Nomina candidatos con autorización administrativa posterior.',
              style: SigoText.subhead.copyWith(color: SigoColors.textPrimary),
            ),
            SigoButton(
              label: 'Nominar candidato',
              style: SigoButtonStyle.secondary,
              onPressed: () => _toast('Nominación simulada enviada'),
            ),
          ],
        ),
        const SigoSwitchRoleButton(),
      ],
    );
  }
}
