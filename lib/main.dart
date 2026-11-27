import 'package:material_ui/material_ui.dart';
import 'package:hotel_booking/pages/dashboard_page.dart';
import 'package:hotel_booking/pages/login_page.dart';
import 'package:hotel_booking/pages/room_list_page.dart';
import 'package:hotel_booking/pages/signup_page.dart';
import 'package:hotel_booking/theme/app_theme.dart';

void main() => runApp(const HotelApp());

class HotelApp extends StatelessWidget {
  const HotelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Azure Bay Hotel',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      initialRoute: '/signup',
      routes: {
        '/signup': (_) => const SignupPage(),
        '/login': (_) => const LoginPage(),
        '/dashboard': (_) => const DashboardPage(),
        '/rooms': (_) => const RoomListPage(),
      },
    );
  }
}
