import 'package:cupertino_ui/cupertino_ui.dart';

import '../../../theme/sigo_theme.dart';
import '../../../widgets/sigo_button.dart';
import '../../../widgets/sigo_card.dart';
import '../../../widgets/sigo_icon.dart';
import '../../../widgets/sigo_nav_bar.dart';
import '../../../widgets/sigo_page.dart';
import '../../../widgets/sigo_pill.dart';
import '../../../widgets/sigo_sheet.dart';
import '../../../widgets/sigo_toast.dart';
import '../cliente_session.dart';

/// 06 · Comunidad.
class ComunidadPage extends StatelessWidget {
  const ComunidadPage({super.key});

  @override
  Widget build(BuildContext context) {
    final session = ClienteScope.of(context);
    return SigoScrollPage(
      header: const SigoLargeTitle(
        eyebrow: 'Nos acompañamos',
        title: 'Comunidad',
        subtitle: 'Comparte un logro, reconoce a otros.',
      ),
      children: [
        SigoButton(
          label: '＋  Compartir foto y nota',
          onPressed: () => _showShareSheet(context, session),
        ),
        for (final post in session.posts)
          _PostCard(post: post, onLike: () => session.toggleLike(post)),
      ],
    );
  }

  void _showShareSheet(BuildContext context, ClienteSession session) {
    showSigoSheet<void>(
      context: context,
      title: 'Comparte tu logro',
      builder: (_) => _ShareContent(session: session),
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({required this.post, required this.onLike});

  final CommunityPost post;
  final VoidCallback onLike;

  static const _photoIcons = {
    'utensils': SigoIcons.utensils,
    'walk': SigoIcons.walk,
    'camera': SigoIcons.camera,
  };

  @override
  Widget build(BuildContext context) {
    return SigoCard(
      children: [
        Row(
          children: [
            SigoAvatar(post.name.characters.first),
            const SizedBox(width: SigoSpace.rowGap),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(post.name, style: SigoText.headline),
                  const SizedBox(height: 4),
                  SigoPill(post.level),
                ],
              ),
            ),
          ],
        ),
        Container(
          height: 150,
          width: double.infinity,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(SigoRadii.control),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [SigoColors.photoStart, SigoColors.photoEnd],
            ),
          ),
          child: SigoIcon(_photoIcons[post.photoIcon] ?? SigoIcons.camera),
        ),
        Row(
          children: [
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onLike,
              child: Row(
                children: [
                  SigoIcon(
                    SigoIcons.heart,
                    color: post.liked
                        ? SigoColors.heart
                        : SigoColors.textPrimary,
                    filled: post.liked,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    '${post.likes + (post.liked ? 1 : 0)}',
                    style: SigoText.headline,
                  ),
                ],
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => showSigoToast(
                context,
                'Reporte simulado: no se envía a ningún servidor',
              ),
              child: const Text('Reportar', style: SigoText.footnote),
            ),
          ],
        ),
        Text(post.note, style: SigoText.body),
      ],
    );
  }
}

/// "Comparte tu logro" (demo modal), local note only.
class _ShareContent extends StatefulWidget {
  const _ShareContent({required this.session});

  final ClienteSession session;

  @override
  State<_ShareContent> createState() => _ShareContentState();
}

class _ShareContentState extends State<_ShareContent> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _publish() {
    final note = _controller.text.trim();
    if (note.isEmpty) {
      showSigoToast(context, 'Añade una nota o fotografía');
      return;
    }
    widget.session.publish(note);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SigoSheetContent(
      children: [
        const Text('Nota motivacional', style: SigoText.footnoteEmph),
        CupertinoTextField(
          controller: _controller,
          placeholder: 'Hoy avancé…',
          placeholderStyle: SigoText.body.copyWith(
            color: SigoColors.textSecondary,
          ),
          style: SigoText.body,
          maxLength: 200,
          minLines: 3,
          maxLines: 5,
          autofocus: true,
          cursorColor: SigoColors.forest,
          padding: const EdgeInsets.all(SigoSpace.inputPadL),
          decoration: BoxDecoration(
            color: SigoColors.surface,
            borderRadius: BorderRadius.circular(SigoRadii.control),
            border: Border.all(color: SigoColors.borderInput),
          ),
        ),
        SigoButton(label: 'Publicar en demostración', onPressed: _publish),
      ],
    );
  }
}
