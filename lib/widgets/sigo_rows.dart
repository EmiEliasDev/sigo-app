import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';
import 'sigo_button.dart';
import 'sigo_card.dart';
import 'sigo_check_icon.dart';
import 'sigo_icon.dart';
import 'sigo_pill.dart';

/// "List Row" component with Chevron / Action / None trailing [script].
class SigoListRow extends StatelessWidget {
  const SigoListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.avatar,
    this.trailingText,
    this.showChevron = false,
    this.action,
    this.onTap,
    this.showDivider = true,
  });

  /// Chevron trailing with a "Ver"-style label.
  const SigoListRow.chevron({
    super.key,
    required this.title,
    this.subtitle,
    this.avatar,
    this.trailingText = 'Ver',
    this.onTap,
    this.showDivider = true,
  }) : showChevron = true,
       action = null;

  final String title;
  final String? subtitle;
  final String? avatar;
  final String? trailingText;
  final bool showChevron;

  /// Small button shown in the Action trailing variant.
  final Widget? action;
  final VoidCallback? onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.only(left: SigoSpace.optionPadL),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              0,
              SigoSpace.rowPadV,
              SigoSpace.optionPadR,
              SigoSpace.rowPadV,
            ),
            child: Row(
              children: [
                if (avatar != null) ...[
                  SigoAvatar(avatar!),
                  const SizedBox(width: SigoSpace.rowGap),
                ],
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: SigoText.subheadEmph),
                      if (subtitle != null) ...[
                        const SizedBox(height: 2),
                        Text(subtitle!, style: SigoText.footnote),
                      ],
                    ],
                  ),
                ),
                if (trailingText != null || showChevron || action != null)
                  const SizedBox(width: SigoSpace.rowGap),
                if (trailingText != null) ...[
                  Text(trailingText!, style: SigoText.subhead),
                  const SizedBox(width: SigoSpace.rowGap),
                ],
                if (showChevron)
                  const Opacity(
                    opacity: 0.45,
                    child: SigoIcon(SigoIcons.chevronRight),
                  ),
                ?action,
              ],
            ),
          ),
          if (showDivider) const SigoDivider(),
        ],
      ),
    );
    if (onTap == null) return row;
    return SigoPressable(onPressed: onTap, child: row);
  }
}

/// "Task Row" component: round checkbox, label and optional points badge.
class SigoTaskRow extends StatelessWidget {
  const SigoTaskRow({
    super.key,
    required this.label,
    required this.checked,
    required this.onChanged,
    this.points,
    this.showDivider = true,
  });

  final String label;
  final bool checked;
  final ValueChanged<bool> onChanged;
  final int? points;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!checked),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: SigoSpace.rowPadV),
            child: Row(
              children: [
                SigoRoundCheckbox(checked: checked),
                const SizedBox(width: SigoSpace.rowGap),
                Expanded(
                  child: Text(
                    label,
                    style: SigoText.subhead.copyWith(
                      color: checked
                          ? SigoColors.textSecondary
                          : SigoColors.textPrimary,
                    ),
                  ),
                ),
                if (points != null) ...[
                  const SizedBox(width: SigoSpace.rowGap),
                  _PointsBadge(points: points!, earned: checked),
                ],
              ],
            ),
          ),
          if (showDivider) const SigoDivider(),
        ],
      ),
    );
  }
}

class SigoRoundCheckbox extends StatelessWidget {
  const SigoRoundCheckbox({super.key, required this.checked});

  final bool checked;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: checked ? SigoColors.forest : null,
        border: checked
            ? null
            : Border.all(color: SigoColors.borderInput, width: 1.5),
      ),
      child: checked
          ? const SigoIcon(
              SigoIcons.check,
              size: 14,
              color: SigoColors.onDark,
              strokeWidth: 3.2,
            )
          : null,
    );
  }
}

class _PointsBadge extends StatelessWidget {
  const _PointsBadge({required this.points, required this.earned});

  final int points;
  final bool earned;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 140),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: earned ? SigoColors.lime : SigoColors.mint,
        borderRadius: BorderRadius.circular(SigoRadii.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '+$points',
            style: SigoText.footnoteEmph.copyWith(color: SigoColors.points),
          ),
          const SizedBox(width: 2),
          const SigoIcon(
            SigoIcons.zap,
            size: 14,
            color: SigoColors.points,
            filled: true,
          ),
        ],
      ),
    );
  }
}

/// Single-choice option row (Body + trailing check), height 48 [script].
class SigoOptionRow extends StatelessWidget {
  const SigoOptionRow({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.showDivider = true,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(left: SigoSpace.optionPadL),
        child: Column(
          children: [
            SizedBox(
              height: SigoSpace.optionRowHeight,
              child: Padding(
                padding: const EdgeInsets.only(right: SigoSpace.optionPadR),
                child: Row(
                  children: [
                    Expanded(child: Text(label, style: SigoText.body)),
                    if (selected)
                      const SigoCheckIcon(color: SigoColors.textPrimary),
                  ],
                ),
              ),
            ),
            if (showDivider) const SigoDivider(),
          ],
        ),
      ),
    );
  }
}

/// "Metric Tile" component [script].
class SigoMetricTile extends StatelessWidget {
  const SigoMetricTile({
    super.key,
    required this.label,
    required this.value,
    required this.caption,
    this.onTap,
  });

  final String label;
  final String value;
  final String caption;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tile = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: SigoSpace.metricPadH,
        vertical: SigoSpace.metricPadV,
      ),
      decoration: BoxDecoration(
        color: SigoColors.surface,
        borderRadius: BorderRadius.circular(SigoRadii.card),
        border: Border.all(color: SigoColors.borderDefault),
      ),
      child: SigoGap(
        gap: SigoSpace.metricGap,
        children: [
          Text(label, style: SigoText.footnote),
          Text(value, style: SigoText.title1),
          Text(
            caption,
            style: SigoText.caption1.copyWith(color: SigoColors.textSecondary),
          ),
        ],
      ),
    );
    if (onTap == null) return tile;
    return SigoPressable(onPressed: onTap, child: tile);
  }
}

/// Two-column metric grid with 12 px gaps [script].
class SigoMetricGrid extends StatelessWidget {
  const SigoMetricGrid({super.key, required this.tiles});

  final List<SigoMetricTile> tiles;

  @override
  Widget build(BuildContext context) {
    return SigoGap(
      gap: SigoSpace.scrollGap,
      children: [
        for (var i = 0; i < tiles.length; i += 2)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: tiles[i]),
                const SizedBox(width: SigoSpace.scrollGap),
                Expanded(
                  child: i + 1 < tiles.length
                      ? tiles[i + 1]
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
