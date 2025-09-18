import 'package:flutter/material.dart';
import 'package:sms3/core/constants/App_colors.dart';
import 'package:sms3/loginscreen/login.dart'; // <-- login page
// Your real screens:
import 'features/dashboard/dashboard_screen.dart';
import 'features/registration/staff_screen.dart';
import 'features/subjects/subject_screen.dart';
import 'features/classes/class_screen.dart';

// ---- Optional: generic placeholder for screens you haven't built yet ----
class PlaceholderPage extends StatelessWidget {
  final String title;
  const PlaceholderPage({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Text(
          '$title Screen',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "School Management",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
      ),
      home: const LoginPage(), // ✅ start with login
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String _currentKey = 'dashboard';

  void _onMenuSelected(String key) {
    setState(() => _currentKey = key);
  }

  Widget _buildScreenFor(String key) {
    bool isDashboard = key == 'dashboard';

    Widget body;
    switch (key) {
      case 'dashboard':
        body = DashboardScreen(onMenuSelect: _onMenuSelected);
        break;
      case 'students':
        body = const PlaceholderPage(title: 'Student Form');
        break;
      case 'classes':
        body = const ClassScreen();
        break;
      case 'staff':
        body = const StaffsScreen();
        break;
      case 'subjects':
        body = const SubjectsScreen();
        break;
      case 'attendance':
        body = const PlaceholderPage(title: 'Attendance');
        break;
      case 'timetable':
        body = const PlaceholderPage(title: 'Timetable');
        break;
      case 'exams':
        body = const PlaceholderPage(title: 'Exams');
        break;
      case 'results':
        body = const PlaceholderPage(title: 'Results');
        break;
      case 'fees':
        body = const PlaceholderPage(title: 'Fees');
        break;
      case 'library':
        body = const PlaceholderPage(title: 'Library');
        break;
      case 'transport':
        body = const PlaceholderPage(title: 'Transport');
        break;
      case 'hostel':
        body = const PlaceholderPage(title: 'Hostel');
        break;
      case 'inventory':
        body = const PlaceholderPage(title: 'Inventory');
        break;
      case 'settings':
        body = const PlaceholderPage(title: 'Settings');
        break;
      case 'about':
        body = const PlaceholderPage(title: 'About');
        break;
      default:
        body = PlaceholderPage(title: key);
    }

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(60),
        child: Row(
          children: [
            // Middle White (SMS branding)
            Expanded(
              child: Container(
                height: double.infinity,
                color: Colors.white,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 6,
                      backgroundColor: AppColors.accent,
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      "SMS",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Right Block (Logout if dashboard, Back otherwise)
            Container(
              height: double.infinity,
              width: 60,
              color: AppColors.background,
              child: isDashboard
                  ? IconButton(
                      icon: Icon(Icons.logout, color: AppColors.primary),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const LoginPage()),
                        );
                      },
                    )
                  : IconButton(
                      icon: Icon(Icons.arrow_back, color: AppColors.primary),
                      onPressed: () {
                        setState(() => _currentKey = 'dashboard');
                      },
                    ),
            ),
          ],
        ),
      ),
      body: body,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildScreenFor(_currentKey),
    );
  }
}
