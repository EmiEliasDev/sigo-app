import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

class SigoLabeledField extends StatelessWidget {
  const SigoLabeledField({
    super.key,
    required this.label,
    required this.controller,
  });

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: SigoText.footnoteEmph),
        const SizedBox(height: SigoSpace.fieldGap),
        SizedBox(
          height: SigoSpace.inputHeight,
          child: CupertinoTextField(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(
              SigoSpace.inputPadL,
              0,
              SigoSpace.inputPadR,
              0,
            ),
            decoration: BoxDecoration(
              color: SigoColors.surface,
              borderRadius: BorderRadius.circular(SigoRadii.control),
              border: Border.all(color: SigoColors.borderInput),
            ),
            style: SigoText.body,
            cursorColor: SigoColors.forest,
          ),
        ),
      ],
    );
  }
}
