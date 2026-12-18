import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';
import 'sigo_button.dart';
import 'sigo_card.dart';

/// Presents a "Bottom Sheet" (frames 08 and 09) over a forest @ 50% scrim.
Future<T?> showSigoSheet<T>({
  required BuildContext context,
  required String title,
  required WidgetBuilder builder,
}) {
  return showCupertinoModalPopup<T>(
    context: context,
    barrierColor: SigoColors.scrim,
    builder: (sheetContext) => SigoSheet(
      title: title,
      child: Builder(builder: builder),
    ),
  );
}

/// "Sheet / Header" + "Sheet Content" [script]: grabber, Title 2 with a
/// "Cerrar" link, content padded 20 / 4 / 20 / 8.
class SigoSheet extends StatelessWidget {
  const SigoSheet({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    return GestureDetector(
      onVerticalDragEnd: (details) {
        if ((details.primaryVelocity ?? 0) > 300) Navigator.of(context).pop();
      },
      child: Padding(
        padding: EdgeInsets.only(
          top: mediaQuery.padding.top + 24,
          bottom: mediaQuery.viewInsets.bottom,
        ),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: SigoColors.canvas,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(SigoRadii.sheet),
            ),
          ),
          child: SafeArea(
            top: false,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _SheetHeader(title: title),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      SigoSpace.sheetPadH,
                      SigoSpace.sheetContentPadTop,
                      SigoSpace.sheetPadH,
                      SigoSpace.sheetContentPadBottom,
                    ),
                    child: child,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SheetHeader extends StatelessWidget {
  const _SheetHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        SigoSpace.sheetPadH,
        SigoSpace.sheetHeaderPadTop,
        SigoSpace.sheetPadH,
        SigoSpace.sheetHeaderPadBottom,
      ),
      child: Column(
        children: [
          Container(
            width: SigoSpace.grabber.width,
            height: SigoSpace.grabber.height,
            decoration: BoxDecoration(
              color: SigoColors.borderInput,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(height: SigoSpace.sheetHeaderGap),
          Row(
            children: [
              Expanded(child: Text(title, style: SigoText.title2)),
              SigoPressable(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  SigoCopy.close,
                  style: SigoText.body.copyWith(color: SigoColors.link),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Sheet content column with the 14 px gap [script].
class SigoSheetContent extends StatelessWidget {
  const SigoSheetContent({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SigoGap(
      gap: SigoSpace.sheetGap,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: children,
    );
  }
}

/// Shows a native action sheet built from label/handler pairs.
Future<void> showSigoActionSheet({
  required BuildContext context,
  String? title,
  String? message,
  required List<SigoSheetAction> actions,
}) {
  return showCupertinoModalPopup<void>(
    context: context,
    builder: (sheetContext) => CupertinoActionSheet(
      title: title == null ? null : Text(title),
      message: message == null ? null : Text(message),
      actions: [
        for (final action in actions)
          CupertinoActionSheetAction(
            isDestructiveAction: action.destructive,
            isDefaultAction: action.isDefault,
            onPressed: () {
              Navigator.of(sheetContext).pop();
              action.onPressed();
            },
            child: Text(action.label),
          ),
      ],
      cancelButton: CupertinoActionSheetAction(
        onPressed: () => Navigator.of(sheetContext).pop(),
        child: const Text(SigoCopy.cancel),
      ),
    ),
  );
}

class SigoSheetAction {
  const SigoSheetAction({
    required this.label,
    required this.onPressed,
    this.destructive = false,
    this.isDefault = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool destructive;
  final bool isDefault;
}
