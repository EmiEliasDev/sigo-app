import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';

class SigoNotice extends StatelessWidget {
  const SigoNotice({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: SigoSpace.noticePadH,
        vertical: SigoSpace.noticePadV,
      ),
      decoration: BoxDecoration(
        color: SigoColors.subtle,
        borderRadius: BorderRadius.circular(SigoRadii.control),
      ),
      child: Text(text, style: SigoText.footnote),
    );
  }
}
