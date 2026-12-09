import 'package:material_ui/material_ui.dart';

import 'pages/home_page.dart';

class SigoApp extends StatelessWidget {
  const SigoApp({super.key});

  static const _seedColor = Color(0xFF3D5AFE);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sigo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
        platform: TargetPlatform.iOS,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _seedColor,
          brightness: Brightness.dark,
        ),
        platform: TargetPlatform.iOS,
      ),
      home: const HomePage(),
    );
  }
}
