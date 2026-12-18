import 'package:cupertino_ui/cupertino_ui.dart';

enum ApprovalStatus { pendiente, aprobado, rechazado }

class Approval {
  Approval({required this.name, required this.note});

  final String name;
  final String note;
  ApprovalStatus status = ApprovalStatus.pendiente;
}

/// Local approvals shared by 17 · Panel (pending count) and 18 · Aprobaciones.
class AdminSession extends ChangeNotifier {
  final List<Approval> approvals = [
    Approval(
      name: 'Luis A.',
      note: 'Ruta acelerada · Coach patrocinador confirmado. Verificación y formación pendientes.',
    ),
    Approval(
      name: 'Elena P.',
      note: 'Ruta ordinaria · verificación y formación confirmadas en esta simulación.',
    ),
  ];

  int get pendingCount =>
      approvals.where((a) => a.status == ApprovalStatus.pendiente).length;

  void setStatus(Approval approval, ApprovalStatus status) {
    approval.status = status;
    notifyListeners();
  }
}

class AdminScope extends InheritedNotifier<AdminSession> {
  const AdminScope({
    super.key,
    required AdminSession session,
    required super.child,
  }) : super(notifier: session);

  static AdminSession of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AdminScope>();
    assert(scope != null, 'No AdminScope above this context.');
    return scope!.notifier!;
  }
}
