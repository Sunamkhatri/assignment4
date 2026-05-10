import 'package:assignment4/views/dashboard_view.dart';
import 'package:flutter/material.dart';




class Assignment4App extends StatelessWidget {
  const Assignment4App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Assignment 4',
      debugShowCheckedModeBanner: false,
      home: DashboardScreen(),
    );
  }
}