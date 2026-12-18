import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

enum SigoPillTone { success, warn, lime }

/// Status pill: padding 9/4, pill radius, Caption 2 [script].
class SigoPill extends StatelessWidget {
  const SigoPill(this.label, {super.key, this.tone = SigoPillTone.success});

  final String label;
  final SigoPillTone tone;

  @override
  Widget build(BuildContext context) {
    final (background, foreground) = switch (tone) {
      SigoPillTone.success => (SigoColors.successBg, SigoColors.successFg),
      SigoPillTone.warn => (SigoColors.warnBg, SigoColors.warnFg),
      SigoPillTone.lime => (SigoColors.lime, SigoColors.forest),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(SigoRadii.pill),
      ),
      child: Text(
        label,
        style: SigoText.caption2.copyWith(
          color: foreground,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

/// Lime avatar with initials: 42×42, radius 15 [script].
class SigoAvatar extends StatelessWidget {
  const SigoAvatar(
    this.initials, {
    super.key,
    this.size = SigoSpace.avatarSize,
  });

  final String initials;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: SigoColors.lime,
        borderRadius: BorderRadius.circular(SigoRadii.avatar),
      ),
      child: Text(
        initials,
        style: SigoText.headline.copyWith(
          color: SigoColors.forest,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

/// Progress track: height 8, pill radius [script].
class SigoProgressBar extends StatelessWidget {
  const SigoProgressBar({
    super.key,
    required this.value,
    this.track = SigoColors.borderDefault,
    this.fill = SigoColors.leaf,
  });

  final double value;
  final Color track;
  final Color fill;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(SigoSpace.progressHeight / 2),
      child: SizedBox(
        height: SigoSpace.progressHeight,
        child: ColoredBox(
          color: track,
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: value.clamp(0, 1),
              heightFactor: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: fill,
                  borderRadius: BorderRadius.circular(
                    SigoSpace.progressHeight / 2,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
