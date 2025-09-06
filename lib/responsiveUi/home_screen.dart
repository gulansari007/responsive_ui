import 'package:flutter/material.dart';

class HomesScreen extends StatefulWidget {
  final Widget mobile;
  final Widget tablet;
  final Widget desktop;
  const HomesScreen({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  State<HomesScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomesScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return constraints.maxWidth < 600
            ? widget.mobile
            : constraints.maxWidth < 1200
            ? widget.tablet
            : widget.desktop;
      },
    );
  }
}
