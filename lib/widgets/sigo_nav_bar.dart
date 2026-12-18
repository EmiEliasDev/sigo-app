import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';
import 'sigo_button.dart';
import 'sigo_icon.dart';

/// "Nav Bar / Large Title": 44 pt bar (wordmark + bell) above eyebrow, large
/// title and subtitle [script].
class SigoLargeTitle extends StatelessWidget {
  const SigoLargeTitle({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.showWordmark = false,
    this.showBell = false,
    this.onWordmarkTap,
    this.onBellTap,
  });

  final String title;
  final String? eyebrow;
  final String? subtitle;
  final bool showWordmark;
  final bool showBell;
  final VoidCallback? onWordmarkTap;
  final VoidCallback? onBellTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        SigoSpace.navPadH,
        0,
        SigoSpace.navPadH,
        SigoSpace.navPadBottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: SigoSpace.navBarHeight,
            child: Row(
              children: [
                if (showWordmark)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: onWordmarkTap,
                    child: const Text(
                      SigoCopy.wordmark,
                      style: SigoText.wordmarkSmall,
                    ),
                  ),
                const Spacer(),
                if (showBell) _BellButton(onTap: onBellTap),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: SigoSpace.titlesPadTop),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (eyebrow != null) ...[
                  Text(eyebrow!.toUpperCase(), style: SigoText.eyebrow),
                  const SizedBox(height: SigoSpace.titlesGap),
                ],
                Text(title, style: SigoText.largeTitle),
                if (subtitle != null) ...[
                  const SizedBox(height: SigoSpace.titlesGap),
                  Text(subtitle!, style: SigoText.subhead),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BellButton extends StatelessWidget {
  const _BellButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final bell = Container(
      width: 36,
      height: 36,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: SigoColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: SigoColors.borderDefault),
      ),
      child: const SigoIcon(SigoIcons.bell, size: 20),
    );
    if (onTap == null) return bell;
    return SigoPressable(onPressed: onTap, child: bell);
  }
}

/// "Nav Bar / Inline": back chevron + label, centered Headline title [script].
class SigoInlineNavBar extends StatelessWidget {
  const SigoInlineNavBar({
    super.key,
    required this.backLabel,
    required this.title,
    this.onBack,
  });

  final String backLabel;
  final String title;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: SigoSpace.navBarHeight,
      color: SigoColors.canvas,
      padding: const EdgeInsets.only(left: 8, right: 16),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: SigoPressable(
              onPressed: onBack ?? () => Navigator.of(context).maybePop(),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SigoIcon(SigoIcons.chevronLeft, color: SigoColors.link),
                  Text(
                    backLabel,
                    style: SigoText.body.copyWith(color: SigoColors.link),
                  ),
                ],
              ),
            ),
          ),
          Text(title, style: SigoText.headline),
        ],
      ),
    );
  }
}
