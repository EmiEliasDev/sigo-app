import 'package:cupertino_ui/cupertino_ui.dart';

import '../../navigation/sigo_navigator.dart';
import '../../theme/sigo_theme.dart';
import '../../widgets/sigo_button.dart';
import '../../widgets/sigo_check_icon.dart';
import '../../widgets/sigo_chip.dart';
import '../../widgets/sigo_notice.dart';
import '../../widgets/sigo_text_field.dart';
import 'interview_result.dart';

class InterviewPage extends StatefulWidget {
  const InterviewPage({
    super.key,
    this.initial = const InterviewResult(),
    this.onContinue,
  });

  final InterviewResult initial;

  /// Overrides the onboarding flow (02 → 03) when retaking the interview
  /// from 07 · Mi perfil.
  final ValueChanged<InterviewResult>? onContinue;

  @override
  State<InterviewPage> createState() => _InterviewPageState();
}

class _InterviewPageState extends State<InterviewPage> {
  late final TextEditingController _nameController;
  late String _objective = widget.initial.objective;
  late String _style = widget.initial.style;
  late String _frequency = widget.initial.frequency;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initial.name);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _continueInterview() {
    final name = _nameController.text.trim();
    final result = InterviewResult(
      name: name.isEmpty ? SigoCopy.sampleNameValue : name,
      objective: _objective,
      style: _style,
      frequency: _frequency,
    );
    final onContinue = widget.onContinue;
    if (onContinue != null) {
      onContinue(result);
    } else {
      SigoNavigator.enterCliente(context, result);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: SigoColors.canvas,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const _LargeTitleHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(
                  SigoSpace.contentH,
                  SigoSpace.scrollPadTop,
                  SigoSpace.contentH,
                  SigoSpace.scrollPadBottom,
                ),
                children: [
                  SigoLabeledField(
                    label: SigoCopy.sampleNameLabel,
                    controller: _nameController,
                  ),
                  const SizedBox(height: SigoSpace.scrollGap),
                  _ObjectiveGroup(
                    selected: _objective,
                    onSelected: (value) => setState(() => _objective = value),
                  ),
                  const SizedBox(height: SigoSpace.scrollGap),
                  _ChipGroup(
                    label: SigoCopy.styleLabel,
                    values: SigoCopy.styles,
                    selected: _style,
                    onSelected: (value) => setState(() => _style = value),
                  ),
                  const SizedBox(height: SigoSpace.scrollGap),
                  _ChipGroup(
                    label: SigoCopy.frequencyLabel,
                    values: SigoCopy.frequencies,
                    selected: _frequency,
                    onSelected: (value) => setState(() => _frequency = value),
                  ),
                  const SizedBox(height: SigoSpace.scrollGap),
                  const SigoNotice(text: SigoCopy.privacyNotice),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                SigoSpace.ctaPadH,
                SigoSpace.ctaPadTop,
                SigoSpace.ctaPadH,
                0,
              ),
              child: SigoButton(
                label: SigoCopy.continueInterview,
                style: SigoButtonStyle.primary,
                onPressed: _continueInterview,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LargeTitleHeader extends StatelessWidget {
  const _LargeTitleHeader();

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
          const SizedBox(height: SigoSpace.navBarHeight),
          const SizedBox(height: SigoSpace.titlesPadTop),
          Text(
            SigoCopy.interviewEyebrow.toUpperCase(),
            style: SigoText.eyebrow,
          ),
          const SizedBox(height: SigoSpace.titlesGap),
          const Text(SigoCopy.interviewTitle, style: SigoText.largeTitle),
          const SizedBox(height: SigoSpace.titlesGap),
          const Text(SigoCopy.interviewSubtitle, style: SigoText.subhead),
        ],
      ),
    );
  }
}

class _ObjectiveGroup extends StatelessWidget {
  const _ObjectiveGroup({required this.selected, required this.onSelected});

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(SigoCopy.objectiveLabel, style: SigoText.footnoteEmph),
        const SizedBox(height: SigoSpace.optionGroupGap),
        DecoratedBox(
          decoration: BoxDecoration(
            color: SigoColors.surface,
            borderRadius: BorderRadius.circular(SigoRadii.card),
            border: Border.all(color: SigoColors.borderDefault),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(SigoRadii.card),
            child: Column(
              children: [
                for (var i = 0; i < SigoCopy.objectives.length; i++)
                  _ObjectiveRow(
                    label: SigoCopy.objectives[i],
                    selected: SigoCopy.objectives[i] == selected,
                    showDivider: i < SigoCopy.objectives.length - 1,
                    onTap: () => onSelected(SigoCopy.objectives[i]),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ObjectiveRow extends StatelessWidget {
  const _ObjectiveRow({
    required this.label,
    required this.selected,
    required this.showDivider,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final bool showDivider;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        children: [
          SizedBox(
            height: SigoSpace.optionRowHeight,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                SigoSpace.optionPadL,
                0,
                SigoSpace.optionPadR,
                0,
              ),
              child: Row(
                children: [
                  Expanded(child: Text(label, style: SigoText.body)),
                  if (selected)
                    const SigoCheckIcon(color: SigoColors.textPrimary),
                ],
              ),
            ),
          ),
          if (showDivider)
            const Padding(
              padding: EdgeInsets.only(left: SigoSpace.optionPadL),
              child: ColoredBox(
                color: SigoColors.borderDefault,
                child: SizedBox(height: 1, width: double.infinity),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChipGroup extends StatelessWidget {
  const _ChipGroup({
    required this.label,
    required this.values,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final List<String> values;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: SigoText.footnoteEmph),
        const SizedBox(height: SigoSpace.chipGroupGap),
        Wrap(
          spacing: SigoSpace.chipGap,
          runSpacing: SigoSpace.chipGap,
          children: [
            for (final value in values)
              SigoChip(
                label: value,
                selected: value == selected,
                onTap: () => onSelected(value),
              ),
          ],
        ),
      ],
    );
  }
}
