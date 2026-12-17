import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

enum SigoButtonStyle { primary, lime }

class SigoButton extends StatefulWidget {
  const SigoButton({
    super.key,
    required this.label,
    required this.style,
    required this.onPressed,
  });

  final String label;
  final SigoButtonStyle style;
  final VoidCallback? onPressed;

  @override
  State<SigoButton> createState() => _SigoButtonState();
}

class _SigoButtonState extends State<SigoButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final background = widget.style == SigoButtonStyle.lime
        ? SigoColors.lime
        : SigoColors.forest;
    final foreground = widget.style == SigoButtonStyle.lime
        ? SigoColors.forest
        : SigoColors.onDark;

    return GestureDetector(
      onTapDown: widget.onPressed == null
          ? null
          : (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: widget.onPressed,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 80),
        opacity: _pressed ? SigoSpace.pressedOpacity : 1,
        child: Container(
          height: SigoSpace.buttonHeight,
          width: double.infinity,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(
            horizontal: SigoSpace.buttonPadH,
          ),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(SigoRadii.control),
          ),
          child: Text(
            widget.label,
            style: SigoText.headline.copyWith(color: foreground),
          ),
        ),
      ),
    );
  }
}
