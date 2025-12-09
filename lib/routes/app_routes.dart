import 'package:get/get.dart';
import '../features/authentication/login/screen/login_screen.dart';
import '../features/authentication/signup/screen/signup_screen.dart';
import '../features/authentication/verification/screen/verification_screen.dart';
import '../features/home/screen/home_screen.dart';
import '../features/languages/screen/languages_screen.dart';
import '../features/navbar/screen/navbar_screen.dart';
import '../features/splash/screen/splash_screen.dart';

class AppRoute {
  static String loginScreen = "/loginScreen";
  static String splashScreen = "/splashScreen";
  static String login = "/login";
  static String signUp = "/signUp";
  static String editProfile = "/editProfile";
  static String verification = "/verification";

  static String navbarScreen = "/navbarScreen";
  static String homeScreen = "/homeScreen";
  static String meditationScreen = "/meditationScreen";
  static String musicScreen = "/musicScreen";
  static String profileScreen = "/profileScreen";
  static String spiritual = "/spiritual";
  static String spiritualTimerScreen = "/spiritualTimerScreen";
  static String playMusicScreen = "/playMusicScreen";
  static String languages = "/languages"; // Added for languages screen

  static String getLoginScreen() => loginScreen;
  static String getSplashScreen() => splashScreen;
  static String getLogin() => login;
  static String getSignUp() => signUp;
  static String getEditProfile() => editProfile;
  static String getVerification() => verification;
  static String getNavbarScreen() => navbarScreen;
  static String getHomeScreen() => homeScreen;
  static String getMeditationScreen() => meditationScreen;
  static String getMusicScreen() => musicScreen;
  static String getProfileScreen() => profileScreen;
  static String getSpiritual() => spiritual;
  static String getSpiritualTimerScreen() => spiritualTimerScreen;
  static String getPlayMusicScreen() =>
      playMusicScreen; // Added for music screen
  static String getLanguages() => languages; // Added for languages screen

  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () => const SplashScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: signUp, page: () => const SignUpScreen()),
    GetPage(name: verification, page: () => const VerificationScreen()),
    GetPage(name: navbarScreen, page: () => NavbarScreen()),
    GetPage(name: homeScreen, page: () => const HomeScreen()),
    GetPage(name: languages, page: () => const LanguagesScreen()),
  ];
}
