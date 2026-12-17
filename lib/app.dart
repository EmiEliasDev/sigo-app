import 'package:cupertino_ui/cupertino_ui.dart';

import 'features/onboarding/welcome_page.dart';
import 'theme/sigo_theme.dart';

class SigoApp extends StatelessWidget {
  const SigoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'sigo.',
      debugShowCheckedModeBanner: false,
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: SigoColors.forest,
        scaffoldBackgroundColor: SigoColors.canvas,
        textTheme: CupertinoTextThemeData(
          textStyle: SigoText.body,
        ),
      ),
      home: WelcomePage(),
    );
  }
}
