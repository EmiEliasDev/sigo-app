/// Fictional assigned clients from the design (`CL` in s3.js).
class CoachClient {
  const CoachClient({
    required this.name,
    required this.initials,
    required this.status,
    required this.day,
    required this.consistency,
  });

  final String name;
  final String initials;
  final String status;
  final String day;

  /// Constancia registrada, 0–100 (demo `clients[].p`).
  final int consistency;
}

const coachClients = <CoachClient>[
  CoachClient(
    name: 'María González',
    initials: 'MG',
    status: 'Necesita apoyo',
    day: 'Día 14 · Segundo reto',
    consistency: 78,
  ),
  CoachClient(
    name: 'Carlos Ramírez',
    initials: 'CR',
    status: 'Sin interacción',
    day: 'Día 10 · 4 días sin registro',
    consistency: 45,
  ),
  CoachClient(
    name: 'Ana Martínez',
    initials: 'AM',
    status: 'Renovación próxima',
    day: 'Día 18 · Primer reto',
    consistency: 91,
  ),
  CoachClient(
    name: 'Luis Aguilar',
    initials: 'LA',
    status: 'Interés en ser embajador',
    day: 'Día 21 · Tercer reto',
    consistency: 86,
  ),
];
