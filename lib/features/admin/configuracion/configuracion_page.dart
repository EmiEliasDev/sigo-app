import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_text_field.dart';
import '../../../widgets/sigo_toast.dart';

/// 20 · Master Admin — Configuración.
class ConfiguracionPage extends StatefulWidget {
  const ConfiguracionPage({super.key});

  @override
  State<ConfiguracionPage> createState() => _ConfiguracionPageState();
}

class _ConfiguracionPageState extends State<ConfiguracionPage> {
  final _price = TextEditingController(text: '49');
  final _points = TextEditingController(text: '1000');
  final _days = TextEditingController(text: '21');

  @override
  void dispose() {
    _price.dispose();
    _points.dispose();
    _days.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: SigoScrollPage(
        header: const SigoLargeTitle(
          eyebrow: 'Master Admin',
          title: 'Configuración',
        ),
        children: [
          const SigoSectionHeader('Parámetros de ejemplo'),
          SigoCard(
            children: [
              SigoLabeledField(
                label: 'Precio por activación (MXN)',
                controller: _price,
                keyboardType: TextInputType.number,
              ),
              SigoLabeledField(
                label: 'Puntos para descuento de \$100',
                controller: _points,
                keyboardType: TextInputType.number,
              ),
              SigoLabeledField(
                label: 'Días de reto',
                controller: _days,
                enabled: false,
              ),
              SigoButton(
                label: 'Guardar configuración simulada',
                onPressed: () {
                  FocusScope.of(context).unfocus();
                  showSigoToast(context, 'Parámetros de prueba guardados');
                },
              ),
            ],
          ),
          const SigoCard(
            children: [
              Text('Políticas y seguridad', style: SigoText.headline),
              Text(
                'Catálogo, moderación, consentimientos, organizaciones y auditoría: configuraciones previstas para implementación.',
                style: SigoText.subhead,
              ),
            ],
          ),
          const SigoSwitchRoleButton(),
        ],
      ),
    );
  }
}
