import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';
import 'sigo_card.dart';

/// Canvas screen with a nav header and the "Content (scroll)" auto-layout:
/// padding 16 / 4 / 16 / 20, vertical gap 12 [script].
///
/// The large-title header scrolls with the content, as iOS large titles do.
/// A [pinnedHeader] (inline nav bar) stays fixed above the scroll view.
class SigoScrollPage extends StatelessWidget {
  const SigoScrollPage({
    super.key,
    this.header,
    this.pinnedHeader,
    required this.children,
  });

  final Widget? header;
  final Widget? pinnedHeader;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: SigoColors.canvas,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            ?pinnedHeader,
            Expanded(
              child: ListView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.paddingOf(context).bottom,
                ),
                children: [
                  ?header,
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      SigoSpace.contentH,
                      SigoSpace.scrollPadTop,
                      SigoSpace.contentH,
                      SigoSpace.scrollPadBottom,
                    ),
                    child: SigoGap(
                      gap: SigoSpace.scrollGap,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: children,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
