import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';
import 'sigo_icon.dart';

/// "Text Field" component. Filled / Focused / Disabled states [script].
class SigoLabeledField extends StatefulWidget {
  const SigoLabeledField({
    super.key,
    required this.label,
    required this.controller,
    this.enabled = true,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final bool enabled;
  final TextInputType? keyboardType;

  @override
  State<SigoLabeledField> createState() => _SigoLabeledFieldState();
}

class _SigoLabeledFieldState extends State<SigoLabeledField> {
  final _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focusNode.hasFocus;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: SigoText.footnoteEmph),
        const SizedBox(height: SigoSpace.fieldGap),
        SizedBox(
          height: SigoSpace.inputHeight,
          child: CupertinoTextField(
            controller: widget.controller,
            focusNode: _focusNode,
            enabled: widget.enabled,
            keyboardType: widget.keyboardType,
            padding: const EdgeInsets.fromLTRB(
              SigoSpace.inputPadL,
              (SigoSpace.inputHeight - 22) / 2 - 1,
              SigoSpace.inputPadR,
              (SigoSpace.inputHeight - 22) / 2 - 1,
            ),
            decoration: _inputDecoration(
              enabled: widget.enabled,
              focused: focused,
            ),
            style: SigoText.body.copyWith(
              color: widget.enabled
                  ? SigoColors.textPrimary
                  : SigoColors.textSecondary,
            ),
            cursorColor: SigoColors.forest,
          ),
        ),
      ],
    );
  }
}

/// Read-only field with the Picker chevron; opens a picker on tap.
class SigoPickerField extends StatelessWidget {
  const SigoPickerField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
    this.showChevron = true,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  /// The design's "Picker" property.
  final bool showChevron;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: SigoText.footnoteEmph),
        const SizedBox(height: SigoSpace.fieldGap),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            height: SigoSpace.inputHeight,
            padding: const EdgeInsets.fromLTRB(
              SigoSpace.inputPadL,
              0,
              SigoSpace.inputPadR,
              0,
            ),
            decoration: _inputDecoration(enabled: true, focused: false),
            child: Row(
              children: [
                Expanded(child: Text(value, style: SigoText.body)),
                if (showChevron)
                  const Opacity(
                    opacity: 0.5,
                    child: SigoIcon(SigoIcons.chevronDown, size: 20),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

BoxDecoration _inputDecoration({required bool enabled, required bool focused}) {
  return BoxDecoration(
    color: enabled ? SigoColors.surface : SigoColors.subtle,
    borderRadius: BorderRadius.circular(SigoRadii.control),
    border: Border.all(
      color: !enabled
          ? SigoColors.borderDefault
          : focused
          ? SigoColors.forest
          : SigoColors.borderInput,
      width: focused ? 2 : 1,
    ),
  );
}
