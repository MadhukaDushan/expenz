import 'package:expenze/screens/main_screen.dart';
import 'package:expenze/screens/onBoarding_screens.dart';
import 'package:material_ui/material_ui.dart';

class Wrapper extends StatefulWidget {
  final bool showMainScreen;
  const new({
    super.key,
    required this.showMainScreen});

  @override
  State<Wrapper> createState() => _WrapperState();
}

class _WrapperState extends State<Wrapper> {
  @override
  Widget build(BuildContext context) {
    return widget.showMainScreen
        ? const MainScreen()
        : const OnboardingScreen();
  }
}
