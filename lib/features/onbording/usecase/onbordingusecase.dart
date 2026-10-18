import 'package:move_app/core/appconstant.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> finishOnboarding() async {
  final prefs = await SharedPreferences.getInstance();

  await prefs.setBool(Appconstant.onboardingCompleted, true);
}

Future<bool> onbordingcomplet() async {
  final prefs = await SharedPreferences.getInstance();

  return prefs.getBool(Appconstant.onboardingCompleted) ?? false;
}
