import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

/// White card: padding 16, vertical gap 10, radius/card, 1 px border [script].
class SigoCard extends StatelessWidget {
  const SigoCard({
    super.key,
    required this.children,
    this.gap = SigoSpace.cardGap,
    this.padding = const EdgeInsets.all(SigoSpace.cardPad),
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  final List<Widget> children;
  final double gap;
  final EdgeInsets padding;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: SigoColors.surface,
        borderRadius: BorderRadius.circular(SigoRadii.card),
        border: Border.all(color: SigoColors.borderDefault),
      ),
      child: SigoGap(
        gap: gap,
        crossAxisAlignment: crossAxisAlignment,
        children: children,
      ),
    );
  }
}

/// Grouped list container; rows draw their own inset dividers [script].
class SigoListCard extends StatelessWidget {
  const SigoListCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: SigoColors.surface,
        borderRadius: BorderRadius.circular(SigoRadii.card),
        border: Border.all(color: SigoColors.borderDefault),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(SigoRadii.card - 1),
        child: Column(children: children),
      ),
    );
  }
}

/// Forest hero card: padding 20, radius/hero [script].
class SigoHeroCard extends StatelessWidget {
  const SigoHeroCard({super.key, required this.children, this.gap = 8});

  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(SigoSpace.heroPad),
      decoration: BoxDecoration(
        color: SigoColors.forest,
        borderRadius: BorderRadius.circular(SigoRadii.hero),
      ),
      child: SigoGap(gap: gap, children: children),
    );
  }
}

/// Section Header: Title 2 + optional Footnote, padding top 8 [script].
class SigoSectionHeader extends StatelessWidget {
  const SigoSectionHeader(this.title, {super.key, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: SigoSpace.sectionPadTop),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: SigoText.title2),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(subtitle!, style: SigoText.footnote),
          ],
        ],
      ),
    );
  }
}

class SigoDivider extends StatelessWidget {
  const SigoDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 1,
      width: double.infinity,
      child: ColoredBox(color: SigoColors.borderDefault),
    );
  }
}

/// Vertical auto-layout equivalent: children separated by a fixed gap.
class SigoGap extends StatelessWidget {
  const SigoGap({
    super.key,
    required this.gap,
    required this.children,
    this.crossAxisAlignment = CrossAxisAlignment.start,
  });

  final double gap;
  final List<Widget> children;
  final CrossAxisAlignment crossAxisAlignment;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: crossAxisAlignment,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) SizedBox(height: gap),
          children[i],
        ],
      ],
    );
  }
}
