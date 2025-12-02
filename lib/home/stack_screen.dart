import 'package:flutter/material.dart';
import 'package:task_quiz_app/model/model.dart';

class StackScreen extends StatelessWidget {
  final int index;

  const StackScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(horizontal: 25),
          width: double.infinity,
          height: 90,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            color: Colors.white,
          ),
          child: Text(
            textAlign: TextAlign.center,
            qusetions[index].question,
            style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ),
        Positioned(
          top: 15,
          left: -30,
          child: CircleAvatar(backgroundColor: Colors.black, radius: 30),
        ),
        Positioned(
          top: 15,
          right: -30,
          child: CircleAvatar(backgroundColor: Colors.black, radius: 30),
        ),
        Positioned(
          top: -30,
          right: MediaQuery.of(context).size.width / 2 - 35,
          child: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 30,
            child: Icon(Icons.check, color: Colors.greenAccent, size: 50),
          ),
        ),
      ],
    );
  }
}
