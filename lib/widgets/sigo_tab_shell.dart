import 'package:cupertino_ui/cupertino_ui.dart';

import '../theme/sigo_theme.dart';
import 'sigo_icon.dart';

class SigoTab {
  const SigoTab({
    required this.label,
    required this.icon,
    required this.builder,
  });

  final String label;
  final SigoIconData icon;
  final WidgetBuilder builder;
}

/// Role tab shell: one navigator per tab (so pushed details keep the tab
/// bar, as in frame 12) and the custom "Tab Bar" from the design.
class SigoTabShell extends StatefulWidget {
  const SigoTabShell({super.key, required this.tabs, this.initialIndex = 0});

  final List<SigoTab> tabs;
  final int initialIndex;

  @override
  State<SigoTabShell> createState() => SigoTabShellState();
}

class SigoTabShellState extends State<SigoTabShell> {
  late int _index = widget.initialIndex;
  late final List<GlobalKey<NavigatorState>> _navigatorKeys = [
    for (final _ in widget.tabs) GlobalKey<NavigatorState>(),
  ];

  int get index => _index;

  void selectTab(int index) {
    if (index == _index) {
      _navigatorKeys[index].currentState?.popUntil((route) => route.isFirst);
      return;
    }
    setState(() => _index = index);
  }

  /// Switches to [index] (resetting its stack) and pushes [route] there.
  Future<T?> pushInTab<T>(int index, Route<T> route) {
    final navigator = _navigatorKeys[index].currentState!;
    navigator.popUntil((r) => r.isFirst);
    if (index != _index) setState(() => _index = index);
    return navigator.push(route);
  }

  @override
  Widget build(BuildContext context) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    return SigoTabShellScope(
      state: this,
      child: CupertinoPageScaffold(
        backgroundColor: SigoColors.canvas,
        resizeToAvoidBottomInset: false,
        child: Column(
          children: [
            Expanded(
              child: MediaQuery.removePadding(
                context: context,
                removeBottom: !keyboardOpen,
                child: IndexedStack(
                  index: _index,
                  children: [
                    for (var i = 0; i < widget.tabs.length; i++)
                      CupertinoTabView(
                        navigatorKey: _navigatorKeys[i],
                        builder: widget.tabs[i].builder,
                      ),
                  ],
                ),
              ),
            ),
            if (!keyboardOpen)
              _SigoTabBar(
                tabs: widget.tabs,
                index: _index,
                onSelected: selectTab,
              ),
          ],
        ),
      ),
    );
  }
}

class SigoTabShellScope extends InheritedWidget {
  const SigoTabShellScope({
    super.key,
    required this.state,
    required super.child,
  });

  final SigoTabShellState state;

  static SigoTabShellState of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<SigoTabShellScope>();
    assert(scope != null, 'No SigoTabShell above this context.');
    return scope!.state;
  }

  @override
  bool updateShouldNotify(SigoTabShellScope oldWidget) =>
      oldWidget.state != state;
}

/// "Tab Bar": white, top hairline, items padded 8 / 2 [script].
class _SigoTabBar extends StatelessWidget {
  const _SigoTabBar({
    required this.tabs,
    required this.index,
    required this.onSelected,
  });

  final List<SigoTab> tabs;
  final int index;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: SigoColors.surface,
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              height: 1,
              width: double.infinity,
              child: ColoredBox(color: SigoColors.borderDefault),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                SigoSpace.tabItemsPadH,
                SigoSpace.tabItemsPadTop,
                SigoSpace.tabItemsPadH,
                4,
              ),
              child: Row(
                children: [
                  for (var i = 0; i < tabs.length; i++)
                    Expanded(
                      child: _SigoTabItem(
                        tab: tabs[i],
                        active: i == index,
                        onTap: () => onSelected(i),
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

/// "Tab Item": 52×30 mint indicator when active, Caption 2 label [script].
class _SigoTabItem extends StatelessWidget {
  const _SigoTabItem({
    required this.tab,
    required this.active,
    required this.onTap,
  });

  final SigoTab tab;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? SigoColors.forest : SigoColors.textSecondary;
    return Semantics(
      button: true,
      selected: active,
      label: tab.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.only(top: SigoSpace.tabItemPadTop),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                width: SigoSpace.tabIndicator.width,
                height: SigoSpace.tabIndicator.height,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: active ? SigoColors.mint : null,
                  borderRadius: BorderRadius.circular(SigoRadii.pill),
                ),
                child: SigoIcon(tab.icon, color: color),
              ),
              const SizedBox(height: SigoSpace.tabItemGap),
              Text(
                tab.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: SigoText.caption2.copyWith(
                  color: color,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
