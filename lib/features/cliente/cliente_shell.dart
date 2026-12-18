import 'package:cupertino_ui/cupertino_ui.dart';

import '../../widgets/sigo_icon.dart';
import '../../widgets/sigo_tab_shell.dart';
import '../onboarding/interview_result.dart';
import 'cliente_session.dart';
import 'comunidad/comunidad_page.dart';
import 'go/go_chat_page.dart';
import 'inicio/inicio_page.dart';
import 'perfil/perfil_page.dart';
import 'plan/mi_plan_page.dart';

abstract final class ClienteTabs {
  static const inicio = 0;
  static const go = 1;
  static const plan = 2;
  static const comunidad = 3;
  static const perfil = 4;
}

/// Cliente role: Inicio · GO · Mi plan · Comunidad · Perfil [script TABS].
class ClienteShell extends StatefulWidget {
  const ClienteShell({super.key, required this.profile});

  final InterviewResult profile;

  @override
  State<ClienteShell> createState() => _ClienteShellState();
}

class _ClienteShellState extends State<ClienteShell> {
  late final ClienteSession _session = ClienteSession(widget.profile);

  @override
  void dispose() {
    _session.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClienteScope(
      session: _session,
      child: SigoTabShell(
        tabs: [
          SigoTab(
            label: 'Inicio',
            icon: SigoIcons.home,
            builder: (_) => const InicioPage(),
          ),
          SigoTab(
            label: 'GO',
            icon: SigoIcons.chat,
            builder: (_) => const GoChatPage(),
          ),
          SigoTab(
            label: 'Mi plan',
            icon: SigoIcons.plan,
            builder: (_) => const MiPlanPage(),
          ),
          SigoTab(
            label: 'Comunidad',
            icon: SigoIcons.heart,
            builder: (_) => const ComunidadPage(),
          ),
          SigoTab(
            label: 'Perfil',
            icon: SigoIcons.user,
            builder: (_) => const PerfilPage(),
          ),
        ],
      ),
    );
  }
}
