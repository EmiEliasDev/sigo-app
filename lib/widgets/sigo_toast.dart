import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

OverlayEntry? _activeToast;
Timer? _toastTimer;

/// Brief confirmation for simulated actions (the demo's `toast()`).
void showSigoToast(BuildContext context, String message) {
  final overlay = Overlay.of(context, rootOverlay: true);
  _toastTimer?.cancel();
  _activeToast?.remove();

  final entry = OverlayEntry(
    builder: (context) => Positioned(
      left: 24,
      right: 24,
      top: MediaQuery.paddingOf(context).top + 8,
      child: IgnorePointer(child: _Toast(message: message)),
    ),
  );
  _activeToast = entry;
  overlay.insert(entry);
  _toastTimer = Timer(const Duration(milliseconds: 2200), () {
    entry.remove();
    if (_activeToast == entry) _activeToast = null;
  });
}

class _Toast extends StatelessWidget {
  const _Toast({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 180),
      builder: (context, t, child) => Opacity(
        opacity: t,
        child: Transform.translate(
          offset: Offset(0, -8 * (1 - t)),
          child: child,
        ),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: SigoColors.forest,
          borderRadius: BorderRadius.circular(SigoRadii.control),
          boxShadow: const [
            BoxShadow(
              color: Color(0x29142F27),
              blurRadius: 20,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: SigoText.footnoteEmph.copyWith(color: SigoColors.onDark),
        ),
      ),
    );
  }
}
