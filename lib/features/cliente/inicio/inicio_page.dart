import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../navigation/sigo_navigator.dart';
import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_icon.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_pill.dart';
import '../../../widgets/sigo_rows.dart';
import '../../../widgets/sigo_tab_shell.dart';
import '../cliente_session.dart';
import '../cliente_shell.dart';

/// 03 · Inicio (scroll completo).
class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    final shell = SigoTabShellScope.of(context);

    return SigoScrollPage(
      header: SigoLargeTitle(
        showWordmark: true,
        showBell: true,
        onWordmarkTap: () => SigoNavigator.confirmSwitchRole(context),
        eyebrow: 'SIGO 21 · Reto individual',
        title: 'Hoy seguimos, ${session.profile.name}.',
      ),
      children: [
        const _ChallengeHero(),
        SigoCard(
          children: [
            const Row(
              children: [
                SigoAvatar('GO'),
                SizedBox(width: SigoSpace.rowGap),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Tu compañero de cada día',
                        style: SigoText.headline,
                      ),
                      SizedBox(height: 2),
                      Text(
                        '¿Organizamos tu día juntos?',
                        style: SigoText.subhead,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SigoButton(
              label: 'Hablar con GO',
              onPressed: () => shell.selectTab(ClienteTabs.go),
            ),
          ],
        ),
        SigoSectionHeader(
          'GO Diario',
          subtitle:
              '${session.completedTasks} de 5 objetivos · +${session.impulsosToday} Impulsos hoy',
        ),
        SigoCard(
          gap: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: SigoSpace.cardPad,
            vertical: 4,
          ),
          children: [
            for (var i = 0; i < ClienteSession.tasks.length; i++)
              SigoTaskRow(
                label: ClienteSession.tasks[i].label,
                points: ClienteSession.tasks[i].points,
                checked: session.isTaskChecked(i),
                onChanged: (value) => session.setTask(i, value),
                showDivider: i < ClienteSession.tasks.length - 1,
              ),
          ],
        ),
        SigoMetricGrid(
          tiles: [
            SigoMetricTile(
              label: 'Mi alimentación',
              value: 'Menú',
              caption: '7 días adaptables',
              onTap: () => shell.selectTab(ClienteTabs.plan),
            ),
            SigoMetricTile(
              label: 'Mis Impulsos',
              value: sigoFormatInt(session.impulsos),
              caption: 'Recompensas',
              onTap: () => shell.selectTab(ClienteTabs.perfil),
            ),
          ],
        ),
        SigoButton(
          label: 'Quiero retomar mi plan',
          style: SigoButtonStyle.secondary,
          onPressed: () {
            session.sendMessage('Quiero volver a empezar');
            shell.selectTab(ClienteTabs.go);
          },
        ),
      ],
    );
  }
}

/// "Hero · Progreso del reto": padding 20, gap 12, radius/hero [script].
class _ChallengeHero extends StatelessWidget {
  const _ChallengeHero();

  @override
  Widget build(BuildContext context) {
    const day = ClienteSession.activeDay;
    const total = ClienteSession.totalDays;
    final percent = (day / total * 100).round();

    return SigoHeroCard(
      gap: 12,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Día $day de $total',
                style: SigoText.title1.copyWith(color: SigoColors.lime),
              ),
            ),
            const SizedBox(width: SigoSpace.rowGap),
            SigoPill('$percent%', tone: SigoPillTone.lime),
          ],
        ),
        Text(
          SigoCopy.tagline,
          style: SigoText.subhead.copyWith(color: SigoColors.onDarkMuted),
        ),
        const SigoProgressBar(
          value: day / total,
          track: SigoColors.heroTrack,
          fill: SigoColors.lime,
        ),
        Row(
          children: [
            for (var i = 0; i < 7; i++) ...[
              if (i > 0) const SizedBox(width: 6),
              Expanded(
                child: _DayTile(index: i, activeIndex: day - 1),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

class _DayTile extends StatelessWidget {
  const _DayTile({required this.index, required this.activeIndex});

  final int index;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    final done = index < activeIndex;
    final current = index == activeIndex;
    return Container(
      height: 34,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: done ? SigoColors.lime : SigoColors.heroDay,
        borderRadius: BorderRadius.circular(SigoRadii.sm),
        border: current ? Border.all(color: SigoColors.lime, width: 1.5) : null,
      ),
      child: done
          ? const SigoIcon(
              SigoIcons.check,
              size: 16,
              color: SigoColors.forest,
              strokeWidth: 3,
            )
          : Text(
              '${index + 1}',
              style: SigoText.footnoteEmph.copyWith(color: SigoColors.onDark),
            ),
    );
  }
}
