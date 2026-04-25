import 'package:flutter/material.dart';

class CustomTabBarView extends StatelessWidget {
  final TabController controller;
  final List<Widget> children;

  CustomTabBarView({required this.controller, required this.children});

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: controller,
      children: children,
    );
  }
}
