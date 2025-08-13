import 'package:get/get.dart';
import 'package:johnchen0213/feature/dashboard/message/screen/message_list_screen.dart';
import 'package:johnchen0213/feature/dashboard/screen/client_details_screen.dart';
import 'package:johnchen0213/feature/dashboard/screen/client_requests_screen.dart';
import 'package:johnchen0213/feature/dashboard/screen/home_dashboard_screen.dart';
import '../feature/Sitter flow/bottom_nav_bar/view/bottom_navbar.dart';
import '../feature/auth/forget_password/view/forget_password_screen.dart';
import '../feature/auth/login/view/login_screen.dart';
import '../feature/auth/register/view/register_screen.dart';
import '../feature/splash_screen/screen/splash_screen.dart';

class AppRoute {
  static String splashScreen = '/splashScreen';
  static String loginScreen = "/loginScreen";
  static String forgetScreen = "/forgetScreen";
  static String registerScreen = "/registerScreen";
  static String dashboardScreen = "/dashboardScreen";

  static String getSplashScreen() => splashScreen;
  static String getLoginScreen() => loginScreen;
  static String getForgetScreen() => forgetScreen;
  static String getRegisterScreen() => registerScreen;
  static String getDashboard() => dashboardScreen;

  static List<GetPage> routes = [
    GetPage(name: splashScreen, page: () =>  SplashScreen()),
    GetPage(name: loginScreen, page: () => LoginScreen()),
    GetPage(name: forgetScreen, page: () => ForgetPasswordScreen()),
    GetPage(name: registerScreen, page: () => RegisterScreen()),
    GetPage(name: dashboardScreen, page: () => BottomNavbar()),
  ];
}
