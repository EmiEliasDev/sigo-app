import 'package:cupertino_ui/cupertino_ui.dart';

import '../onboarding/interview_result.dart';

class ChatMessage {
  const ChatMessage({required this.fromGo, required this.text});

  final bool fromGo;
  final String text;
}

class DailyTask {
  const DailyTask(this.label, this.points);

  final String label;
  final int points;
}

class CommunityPost {
  CommunityPost({
    required this.name,
    required this.level,
    required this.likes,
    required this.note,
    required this.photoIcon,
    this.liked = false,
  });

  final String name;
  final String level;
  final int likes;
  final String note;
  final String photoIcon;
  bool liked;
}

/// Local, in-memory state shared by the Cliente tabs and sheets
/// (fictional data from the design; nothing leaves the device).
class ClienteSession extends ChangeNotifier {
  ClienteSession(InterviewResult profile) : _profile = profile;

  InterviewResult _profile;
  InterviewResult get profile => _profile;

  static const activeDay = 5;
  static const totalDays = 21;
  static const _baseImpulsos = 1850;
  static const historicBonus = 500;

  static const tasks = <DailyTask>[
    DailyTask('Registrar mi alimentación', 20),
    DailyTask('Registrar hidratación', 10),
    DailyTask('Realizar mi actividad', 20),
    DailyTask('Conversar con GO', 10),
    DailyTask('Evaluación diaria', 15),
  ];
  static const activityTaskIndex = 2;

  final List<bool> _taskChecks = [true, true, false, false, false];
  bool isTaskChecked(int index) => _taskChecks[index];
  int get completedTasks => _taskChecks.where((c) => c).length;
  int get impulsosToday => [
    for (var i = 0; i < tasks.length; i++)
      if (_taskChecks[i]) tasks[i].points,
  ].fold(0, (a, b) => a + b);
  int get impulsos => _baseImpulsos + impulsosToday;

  void setTask(int index, bool value) {
    _taskChecks[index] = value;
    notifyListeners();
  }

  // 05 · Mi plan
  static const meals = <String>[
    'Pollo con arroz y verduras',
    'Tacos de frijoles y verduras',
    'Ensalada de pollo con tortilla',
  ];
  int _mealIndex = 0;
  String get lunch => meals[_mealIndex];

  void swapLunch() {
    _mealIndex = (_mealIndex + 1) % meals.length;
    notifyListeners();
  }

  static const durations = <String>['10 minutos', '15 minutos', '25 minutos'];
  int _durationIndex = 1;
  int get durationIndex => _durationIndex;

  void selectDuration(int index) {
    _durationIndex = index;
    notifyListeners();
  }

  bool get activityDone => _taskChecks[activityTaskIndex];

  void markActivityDone() => setTask(activityTaskIndex, true);

  static const shoppingItems = <String>[
    'Pollo',
    'Arroz',
    'Frijoles',
    'Tortillas',
    'Verduras',
    'Fruta',
    'Yogur natural',
  ];
  final List<bool> _shoppingChecks = [
    true,
    true,
    false,
    false,
    false,
    false,
    false,
  ];
  bool isShoppingChecked(int index) => _shoppingChecks[index];

  void toggleShopping(int index) {
    _shoppingChecks[index] = !_shoppingChecks[index];
    notifyListeners();
  }

  // 04 · GO
  late final List<ChatMessage> _chat = [
    ChatMessage(
      fromGo: true,
      text:
          '¡Hola, ${_profile.name}! Hoy seguimos. ¿Cómo te fue con tu alimentación ayer?',
    ),
    const ChatMessage(fromGo: false, text: 'No tuve tiempo de cocinar'),
    const ChatMessage(
      fromGo: true,
      text: '¿Quieres adaptar tu menú a opciones rápidas? Podemos empezar con comidas que no requieran mucha preparación.',
    ),
  ];
  List<ChatMessage> get chat => List.unmodifiable(_chat);

  /// Adds the user's message and GO's scripted reply (demo `quick()`).
  /// Returns true when the message asks for an appointment.
  bool sendMessage(String message) {
    final text = message.trim();
    if (text.isEmpty) return false;
    _chat.add(ChatMessage(fromGo: false, text: text));
    final s = text.toLowerCase();
    final wantsAppointment = s.contains('cita') || s.contains('ayuda');
    final String reply;
    if (wantsAppointment) {
      reply = 'Podemos solicitar una cita con tu Coach. Elige un horario cuando quieras.';
    } else if (s.contains('volver') || s.contains('retomar')) {
      reply = 'Podemos retomar con una meta pequeña. ¿Prefieres organizar una comida o caminar unos minutos?';
    } else if (s.contains('tiempo') || s.contains('cocinar')) {
      reply = '¿Quieres adaptar tu menú a opciones rápidas? Podemos empezar con comidas que no requieran mucha preparación.';
    } else {
      reply = 'Gracias por contármelo. ¿Qué cambio pequeño te resultaría más fácil hoy?';
    }
    _chat.add(ChatMessage(fromGo: true, text: reply));
    notifyListeners();
    return wantsAppointment;
  }

  /// Retaking 02 from Perfil restarts the conversation (demo `onboard()`).
  void updateProfile(InterviewResult profile) {
    _profile = profile;
    _chat
      ..clear()
      ..add(
        ChatMessage(
          fromGo: true,
          text: 'Hola, ${profile.name}. ¿Qué te motivó a comenzar?',
        ),
      );
    notifyListeners();
  }

  void updatePreferences({String? style, String? frequency}) {
    _profile = InterviewResult(
      name: _profile.name,
      objective: _profile.objective,
      style: style ?? _profile.style,
      frequency: frequency ?? _profile.frequency,
    );
    notifyListeners();
  }

  // 06 · Comunidad
  final List<CommunityPost> posts = [
    CommunityPost(
      name: 'Ana M.',
      level: 'Constante',
      likes: 24,
      note: 'Hoy pude preparar mi desayuno antes de salir. Un paso a la vez.',
      photoIcon: 'utensils',
    ),
    CommunityPost(
      name: 'Carlos R.',
      level: 'Embajador',
      likes: 38,
      note: 'No tenía mucho tiempo, pero hice mi caminata. ¡Seguimos!',
      photoIcon: 'walk',
    ),
  ];

  void toggleLike(CommunityPost post) {
    post.liked = !post.liked;
    notifyListeners();
  }

  void publish(String note) {
    posts.insert(
      0,
      CommunityPost(
        name: '${_profile.name} G.',
        level: 'Constante',
        likes: 0,
        note: note,
        photoIcon: 'camera',
      ),
    );
    notifyListeners();
  }

  // 08 / 09 sheets
  bool appointmentRequested = false;
  bool renewalRequested = false;
  bool redeemImpulsos = true;

  void requestAppointment() {
    appointmentRequested = true;
    notifyListeners();
  }

  void setRedeem(bool value) {
    redeemImpulsos = value;
    notifyListeners();
  }

  void requestRenewal() {
    renewalRequested = true;
    notifyListeners();
  }
}

class ClienteScope extends InheritedNotifier<ClienteSession> {
  const ClienteScope({
    super.key,
    required ClienteSession session,
    required super.child,
  }) : super(notifier: session);

  static ClienteSession of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ClienteScope>();
    assert(scope != null, 'No ClienteScope above this context.');
    return scope!.notifier!;
  }
}
