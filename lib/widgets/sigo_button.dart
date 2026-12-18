import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

enum SigoButtonStyle { primary, secondary, lime, plain }

class SigoButton extends StatelessWidget {
  const SigoButton({
    super.key,
    required this.label,
    this.style = SigoButtonStyle.primary,
    required this.onPressed,
  });

  final String label;
  final SigoButtonStyle style;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final (background, foreground, border) = switch (style) {
      SigoButtonStyle.primary => (SigoColors.forest, SigoColors.onDark, null),
      SigoButtonStyle.secondary => (
        SigoColors.subtle,
        SigoColors.forest,
        SigoColors.borderDefault,
      ),
      SigoButtonStyle.lime => (SigoColors.lime, SigoColors.forest, null),
      SigoButtonStyle.plain => (null, SigoColors.link, null),
    };

    return SigoPressable(
      onPressed: onPressed,
      child: Container(
        height: SigoSpace.buttonHeight,
        width: double.infinity,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: SigoSpace.buttonPadH),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(SigoRadii.control),
          border: border == null ? null : Border.all(color: border),
        ),
        child: Text(
          label,
          style: SigoText.headline.copyWith(color: foreground),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

enum SigoSmallButtonStyle { secondary, primary }

/// "Button Small" component: height 32, pill radius [script].
class SigoSmallButton extends StatelessWidget {
  const SigoSmallButton({
    super.key,
    required this.label,
    this.style = SigoSmallButtonStyle.secondary,
    required this.onPressed,
  });

  final String label;
  final SigoSmallButtonStyle style;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final primary = style == SigoSmallButtonStyle.primary;
    return SigoPressable(
      onPressed: onPressed,
      child: Container(
        height: SigoSpace.smallButtonHeight,
        padding: const EdgeInsets.symmetric(
          horizontal: SigoSpace.smallButtonPadH,
        ),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: primary ? SigoColors.forest : SigoColors.subtle,
          borderRadius: BorderRadius.circular(SigoRadii.pill),
        ),
        child: Text(
          label,
          style: SigoText.footnoteEmph.copyWith(
            color: primary ? SigoColors.onDark : SigoColors.forest,
          ),
        ),
      ),
    );
  }
}

/// Applies the design's Pressed (0.82) and Disabled (0.4) opacity states.
class SigoPressable extends StatefulWidget {
  const SigoPressable({
    super.key,
    required this.onPressed,
    required this.child,
  });

  final VoidCallback? onPressed;
  final Widget child;

  @override
  State<SigoPressable> createState() => _SigoPressableState();
}

class _SigoPressableState extends State<SigoPressable> {
  bool _pressed = false;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: enabled ? (_) => _setPressed(true) : null,
      onTapUp: enabled ? (_) => _setPressed(false) : null,
      onTapCancel: enabled ? () => _setPressed(false) : null,
      onTap: widget.onPressed,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 80),
        opacity: !enabled
            ? SigoSpace.disabledOpacity
            : _pressed
            ? SigoSpace.pressedOpacity
            : 1,
        child: widget.child,
      ),
    );
  }
}
