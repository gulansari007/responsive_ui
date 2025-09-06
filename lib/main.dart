import 'package:flutter/material.dart';
import 'package:responsive_ui/responsiveUi/desktop_screen.dart';
import 'package:responsive_ui/responsiveUi/home_screen.dart';
import 'package:responsive_ui/responsiveUi/mobile_screen.dart';
import 'package:responsive_ui/responsiveUi/tablet_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: HomesScreen(
        mobile: MobileScreen(),
        tablet: TabletScreen(),
        desktop: DesktopScreen(),
      ),
    );
  }
}
