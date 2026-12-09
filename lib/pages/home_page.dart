import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Sigo')),
      body: SafeArea(
        child: Center(
          child: Text('Home', style: textTheme.headlineMedium),
        ),
      ),
    );
  }
}
