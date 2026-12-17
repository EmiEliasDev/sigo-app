import 'package:cupertino_ui/cupertino_ui.dart';

import '../../theme/sigo_theme.dart';
import '../../widgets/sigo_button.dart';
import '../../widgets/sigo_check_icon.dart';
import 'interview_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  int _selectedIndex = 0;

  void _continue() {
    Navigator.of(context).push(
      CupertinoPageRoute<void>(
        builder: (_) => const InterviewPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: SigoColors.forest,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            SigoSpace.screenPadH,
            SigoSpace.screenPadTop,
            SigoSpace.screenPadH,
            SigoSpace.screenPadBottom,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Brand(),
              const SizedBox(height: SigoSpace.contentGap),
              _Roles(
                selectedIndex: _selectedIndex,
                onSelected: (index) => setState(() => _selectedIndex = index),
              ),
              const Spacer(),
              const SizedBox(height: SigoSpace.contentGap),
              _Footer(onContinue: _continue),
            ],
          ),
        ),
      ),
    );
  }
}

class _Brand extends StatelessWidget {
  const _Brand();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(SigoCopy.wordmark, style: SigoText.wordmark),
        const SizedBox(height: SigoSpace.brandGap),
        Text(
          SigoCopy.tagline,
          style: SigoText.title3.copyWith(color: SigoColors.onDark),
        ),
      ],
    );
  }
}

class _Roles extends StatelessWidget {
  const _Roles({
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          SigoCopy.exploreAs.toUpperCase(),
          style: SigoText.eyebrow.copyWith(color: SigoColors.onDarkMuted),
        ),
        const SizedBox(height: SigoSpace.rolesGap),
        for (var i = 0; i < SigoCopy.roles.length; i++) ...[
          if (i > 0) const SizedBox(height: SigoSpace.rolesGap),
          _RoleCard(
            role: SigoCopy.roles[i],
            selected: i == selectedIndex,
            onTap: () => onSelected(i),
          ),
        ],
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.role,
    required this.selected,
    required this.onTap,
  });

  final SigoRole role;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final titleColor = selected ? SigoColors.forest : SigoColors.onDark;
    final subtitleColor = selected ? SigoColors.forest : SigoColors.onDarkMuted;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: SigoSpace.rolePadH,
          vertical: SigoSpace.rolePadV,
        ),
        decoration: BoxDecoration(
          color: selected ? SigoColors.lime : SigoColors.roleUnselected,
          borderRadius: BorderRadius.circular(SigoRadii.control),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    role.title,
                    style: SigoText.headline.copyWith(color: titleColor),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    role.subtitle,
                    style: SigoText.footnote.copyWith(color: subtitleColor),
                  ),
                ],
              ),
            ),
            if (selected) ...[
              const SizedBox(width: SigoSpace.roleInnerGap),
              const SigoCheckIcon(color: SigoColors.forest),
            ],
          ],
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer({required this.onContinue});

  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SigoButton(
          label: SigoCopy.continueLabel,
          style: SigoButtonStyle.lime,
          onPressed: onContinue,
        ),
        const SizedBox(height: SigoSpace.footerGap),
        const Text(
          SigoCopy.prototypeDisclaimer,
          style: SigoText.caption1,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
