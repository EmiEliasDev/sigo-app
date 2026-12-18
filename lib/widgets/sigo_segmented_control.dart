import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

/// Segmented Control: height 36, padding 2, bg/subtle track, white selected
/// segment with an 8% drop shadow [script].
class SigoSegmentedControl extends StatelessWidget {
  const SigoSegmentedControl({
    super.key,
    required this.segments,
    required this.selectedIndex,
    required this.onChanged,
  });

  final List<String> segments;
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: SigoSpace.segmentHeight,
      padding: const EdgeInsets.all(SigoSpace.segmentPad),
      decoration: BoxDecoration(
        color: SigoColors.subtle,
        borderRadius: BorderRadius.circular(SigoRadii.segment),
      ),
      child: Row(
        children: [
          for (var i = 0; i < segments.length; i++)
            Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => onChanged(i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  curve: Curves.easeOut,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i == selectedIndex ? SigoColors.surface : null,
                    borderRadius: BorderRadius.circular(SigoRadii.segmentThumb),
                    boxShadow: i == selectedIndex
                        ? const [
                            BoxShadow(
                              color: Color(0x14000000),
                              offset: Offset(0, 2),
                              blurRadius: 6,
                            ),
                          ]
                        : null,
                  ),
                  child: Text(
                    segments[i],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: i == selectedIndex
                        ? SigoText.footnoteEmph
                        : SigoText.footnote.copyWith(
                            color: SigoColors.textPrimary,
                          ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
