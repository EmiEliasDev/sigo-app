import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

class SigoChip extends StatelessWidget {
  const SigoChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: SigoSpace.chipHeight,
        padding: const EdgeInsets.symmetric(horizontal: SigoSpace.chipPadH),
        decoration: BoxDecoration(
          color: selected ? SigoColors.forest : SigoColors.surface,
          borderRadius: BorderRadius.circular(SigoRadii.pill),
          border: selected
              ? null
              : Border.all(color: SigoColors.borderDefault),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            label,
            style: SigoText.footnoteEmph.copyWith(
              color: selected ? SigoColors.onDark : SigoColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}
