import '../../theme/sigo_theme.dart';

/// Values captured by 02 · Conoce a GO (local only, never persisted).
class InterviewResult {
  const InterviewResult({
    this.name = SigoCopy.sampleNameValue,
    this.objective = 'Mejorar hábitos',
    this.style = 'Motivador',
    this.frequency = 'Moderado',
  });

  final String name;
  final String objective;
  final String style;
  final String frequency;
}
