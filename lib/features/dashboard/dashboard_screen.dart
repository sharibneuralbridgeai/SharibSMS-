import 'package:flutter/material.dart';
import 'package:sms3/core/widgets/home_body.dart';

class DashboardScreen extends StatefulWidget {
  final ValueChanged<String> onMenuSelect; // ✅ callback to parent

  const DashboardScreen({super.key, required this.onMenuSelect});

  @override
  State<DashboardScreen> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Scrolling(onMenuSelect: widget.onMenuSelect), // ✅ scrolling bar
      ),
    );
  }
}
