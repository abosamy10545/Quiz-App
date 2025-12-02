import 'package:flutter/material.dart';
import 'package:task_quiz_app/home/home_screen.dart';
import 'package:task_quiz_app/model/model.dart';

class PageViewScreen extends StatefulWidget {
  const PageViewScreen({super.key});

  @override
  State<PageViewScreen> createState() => _PageViewScreenState();
}

class _PageViewScreenState extends State<PageViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView.builder(
        itemCount: qusetions.length,
        itemBuilder: (BuildContext context, int index) {
          return HomeScreen(index: index,);
        },
      ),
    );
  }
}
