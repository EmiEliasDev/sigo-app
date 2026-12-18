import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_chip.dart';
import '../../../widgets/sigo_icon.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_notice.dart';
import '../../../widgets/sigo_toast.dart';
import '../cliente_session.dart';
import '../sheets/solicitar_cita_sheet.dart';

/// 04 · GO — conversación.
class GoChatPage extends StatefulWidget {
  const GoChatPage({super.key});

  @override
  State<GoChatPage> createState() => _GoChatPageState();
}

class _GoChatPageState extends State<GoChatPage> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  ClienteSession? _session;
  int _messageCount = 0;

  static const _quickReplies = <(String, String?)>[
    ('No tuve tiempo', 'No tuve tiempo de cocinar'),
    ('Retomar', 'Quiero volver a empezar'),
    ('Pedir ayuda', 'Quiero una cita'),
    ('Solicitar cita con mi Coach', null),
  ];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final session = ClienteScope.of(context);
    if (session.chat.length != _messageCount) {
      _messageCount = session.chat.length;
      _scrollToEnd();
    }
    _session = session;
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  void _send(String text) {
    final session = _session!;
    final wantsAppointment = session.sendMessage(text);
    if (wantsAppointment) showSolicitarCitaSheet(context, session);
  }

  void _submitComposer() {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    _controller.clear();
    _send(text);
  }

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    final messages = session.chat;

    return CupertinoPageScaffold(
      backgroundColor: SigoColors.canvas,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: ListView(
                controller: _scrollController,
                padding: EdgeInsets.zero,
                children: [
                  SigoLargeTitle(
                    eyebrow: 'Tu acompañamiento',
                    title: 'Habla con GO',
                    subtitle:
                        '${session.profile.style} · ${session.profile.frequency}',
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      SigoSpace.contentH,
                      SigoSpace.scrollPadTop,
                      SigoSpace.contentH,
                      SigoSpace.scrollGap,
                    ),
                    child: Column(
                      children: [
                        const SigoNotice(
                          text: 'Conversación simulada con respuestas predefinidas. No es IA real.',
                        ),
                        for (final message in messages) ...[
                          const SizedBox(height: SigoSpace.scrollGap),
                          _ChatBubble(message: message),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                SigoSpace.contentH,
                0,
                SigoSpace.contentH,
                SigoSpace.scrollGap,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Wrap(
                  spacing: SigoSpace.chipGap,
                  runSpacing: SigoSpace.chipGap,
                  children: [
                    for (final (label, message) in _quickReplies)
                      SigoChip(
                        label: label,
                        selected: false,
                        onTap: () => message == null
                            ? showSolicitarCitaSheet(context, session)
                            : _send(message),
                      ),
                  ],
                ),
              ),
            ),
            _Composer(
              controller: _controller,
              onSend: _submitComposer,
              onMic: () => showSigoToast(
                context,
                'Audio: previsto para desarrollo; no se graba en esta demo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Chat Bubble": max 280, padding 14/10, 18 radius with a 4 tail [script].
class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final fromGo = message.fromGo;
    const big = Radius.circular(SigoRadii.bubble);
    const tail = Radius.circular(SigoRadii.bubbleTail);

    return Align(
      alignment: fromGo ? Alignment.centerLeft : Alignment.centerRight,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: SigoSpace.bubbleMaxWidth),
        child: Container(
          width: fromGo ? SigoSpace.bubbleMaxWidth : null,
          padding: const EdgeInsets.symmetric(
            horizontal: SigoSpace.bubblePadH,
            vertical: SigoSpace.bubblePadV,
          ),
          decoration: BoxDecoration(
            color: fromGo ? SigoColors.surface : SigoColors.forest,
            border: fromGo ? Border.all(color: SigoColors.borderDefault) : null,
            borderRadius: BorderRadius.only(
              topLeft: big,
              topRight: big,
              bottomLeft: fromGo ? tail : big,
              bottomRight: fromGo ? big : tail,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (fromGo) ...[
                Text(
                  'GO',
                  style: SigoText.footnoteEmph.copyWith(
                    color: SigoColors.points,
                  ),
                ),
                const SizedBox(height: 2),
              ],
              Text(
                message.text,
                style: SigoText.body.copyWith(
                  color: fromGo ? SigoColors.textPrimary : SigoColors.onDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Composer: mic, pill input, forest send button [script].
class _Composer extends StatelessWidget {
  const _Composer({
    required this.controller,
    required this.onSend,
    required this.onMic,
  });

  final TextEditingController controller;
  final VoidCallback onSend;
  final VoidCallback onMic;

  @override
  Widget build(BuildContext context) {
    const control = SigoSpace.composerControl;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: SigoColors.surface,
        border: Border(top: BorderSide(color: SigoColors.borderDefault)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: SigoSpace.composerPadH,
          vertical: SigoSpace.composerPadV,
        ),
        child: Row(
          children: [
            _RoundIconButton(
              icon: SigoIcons.mic,
              background: SigoColors.subtle,
              iconColor: SigoColors.textPrimary,
              onTap: onMic,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: SizedBox(
                height: control,
                child: CupertinoTextField(
                  controller: controller,
                  placeholder: 'Cuéntame cómo te fue…',
                  placeholderStyle: SigoText.body.copyWith(
                    color: SigoColors.textSecondary,
                  ),
                  style: SigoText.body,
                  cursorColor: SigoColors.forest,
                  textInputAction: TextInputAction.send,
                  onSubmitted: (_) => onSend(),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: SigoColors.canvas,
                    borderRadius: BorderRadius.circular(control / 2),
                    border: Border.all(color: SigoColors.borderInput),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            _RoundIconButton(
              icon: SigoIcons.send,
              background: SigoColors.forest,
              iconColor: SigoColors.onDark,
              onTap: onSend,
            ),
          ],
        ),
      ),
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  const _RoundIconButton({
    required this.icon,
    required this.background,
    required this.iconColor,
    required this.onTap,
  });

  final SigoIconData icon;
  final Color background;
  final Color iconColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: SigoSpace.composerControl,
        height: SigoSpace.composerControl,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: SigoIcon(icon, size: 20, color: iconColor),
      ),
    );
  }
}
