import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_chip.dart';
import '../../../widgets/sigo_icon.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_segmented_control.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../../../widgets/sigo_toast.dart';
import '../cliente_session.dart';
import '../cliente_shell.dart';

enum PlanTab { alimentacion, actividad, listaCompra }

/// 05 · Mi plan — Alimentación, 05a · Actividad, 05b · Lista de compra.
class MiPlanPage extends StatefulWidget {
  const MiPlanPage({super.key});

  @override
  State<MiPlanPage> createState() => _MiPlanPageState();
}

class _MiPlanPageState extends State<MiPlanPage> {
  static const _segments = ['Alimentación', 'Actividad', 'Lista de compra'];

  PlanTab _tab = PlanTab.alimentacion;

  @override
  Widget build(BuildContext context) {
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'Tu bienestar',
        title: 'Mi plan',
        subtitle: 'Guía ilustrativa, no prescripción nutricional.',
      ),
      children: [
        SigoSegmentedControl(
          segments: _segments,
          selectedIndex: _tab.index,
          onChanged: (i) => setState(() => _tab = PlanTab.values[i]),
        ),
        ...switch (_tab) {
          PlanTab.alimentacion => const [_AlimentacionTab()],
          PlanTab.actividad => const [_ActivityCard(showIcon: true)],
          PlanTab.listaCompra => const [_ShoppingList()],
        },
      ],
    );
  }
}

/// 05 content.
class _AlimentacionTab extends StatelessWidget {
  const _AlimentacionTab();

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    final shell = SigoTabShellScope.of(context);

    return SigoGap(
      gap: SigoSpace.scrollGap,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SigoListCard(
          children: [
            const SigoListRow(
              title: '7:30 · Desayuno',
              subtitle: 'Producto adquirido, según etiqueta y orientación profesional',
            ),
            SigoListRow.chevron(
              title: '14:00 · Comida',
              subtitle: session.lunch,
              trailingText: 'Cambiar',
              onTap: () {
                session.swapLunch();
                showSigoToast(context, 'Comida sustituida en la demo');
              },
            ),
            const SigoListRow(
              title: '20:00 · Cena',
              subtitle: 'Quesadillas con verduras',
              showDivider: false,
            ),
          ],
        ),
        const Text(
          'Ejemplos de comidas; cantidades y adecuación se validarán profesionalmente.',
          style: SigoText.footnote,
        ),
        SigoButton(
          label: '¿Qué puedo comer?',
          onPressed: () {
            session.sendMessage('No sé qué comer');
            shell.selectTab(ClienteTabs.go);
          },
        ),
        const SigoSectionHeader('Actividad de hoy'),
        const _ActivityCard(showIcon: false),
      ],
    );
  }
}

/// "Caminata a ritmo cómodo" card shared by 05 and 05a.
class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.showIcon});

  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    const title = Text('Caminata a ritmo cómodo', style: SigoText.headline);

    return SigoCard(
      children: [
        if (showIcon)
          const Row(
            children: [
              SigoIcon(SigoIcons.walk),
              SizedBox(width: 8),
              Expanded(child: title),
            ],
          )
        else
          title,
        const Text('Elige cuánto tiempo tienes hoy.', style: SigoText.subhead),
        Wrap(
          spacing: SigoSpace.chipGap,
          runSpacing: SigoSpace.chipGap,
          children: [
            for (var i = 0; i < ClienteSession.durations.length; i++)
              SigoChip(
                label: ClienteSession.durations[i],
                selected: i == session.durationIndex,
                onTap: () => session.selectDuration(i),
              ),
          ],
        ),
        SigoButton(
          label: session.activityDone ? '✓ Registrada' : 'Marcar realizada',
          style: SigoButtonStyle.secondary,
          onPressed: session.activityDone ? null : session.markActivityDone,
        ),
      ],
    );
  }
}

/// 05b content: task rows without points badges.
class _ShoppingList extends StatelessWidget {
  const _ShoppingList();

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    const items = ClienteSession.shoppingItems;

    return SigoCard(
      gap: 0,
      padding: const EdgeInsets.symmetric(
        horizontal: SigoSpace.cardPad,
        vertical: 4,
      ),
      children: [
        for (var i = 0; i < items.length; i++)
          SigoTaskRow(
            label: items[i],
            checked: session.isShoppingChecked(i),
            onChanged: (_) => session.toggleShopping(i),
            showDivider: i < items.length - 1,
          ),
      ],
    );
  }
}
