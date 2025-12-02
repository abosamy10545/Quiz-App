import 'package:flutter/material.dart';
import 'package:task_quiz_app/home/stack_screen.dart';
import 'package:task_quiz_app/model/model.dart';

// ignore: must_be_immutable
class HomeScreen extends StatefulWidget {
  HomeScreen({super.key, required this.index});
  int index;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int? selectindex;
  int score = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              Text(
                'Simple Quiz App',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Text(
                    'Question ${widget.index + 1} / ${qusetions.length}',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
              Spacer(),
              StackScreen(index: widget.index),
              const SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(parent: null),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectindex = index;
                      });
                    },
                    child: Container(
                      width: 200,
                      height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: selectindex == index
                            ? Color(0xffffa826)
                            : Colors.white,
                      ),
                      child: Center(
                        child: Text(
                          textAlign: TextAlign.center,
                          qusetions[widget.index].answers.keys.toList()[index],
                          style: TextStyle(
                            color: selectindex == index
                                ? Colors.white
                                : Colors.black,
                            fontSize: 20,
                          ),
                        ),
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 10),
                itemCount: qusetions[widget.index].answers.length,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                  fixedSize: Size(MediaQuery.of(context).size.width, 55),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  setState(() {
                    qusetions[widget.index].answers.values
                                .toList()[selectindex!] ==
                            true
                        ? score++
                        : score;

                    if (widget.index < qusetions.length - 1) {
                      widget.index++;
                    } else {
                      showDialog(
                        context: context,
                        builder: (context) {
                          return AlertDialog(
                            title: Center(
                              child: Text(
                                'Passed | Score $score',
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                            actions: [
                              Center(
                                child: TextButton(
                                  onPressed: () {
                                    setState(() {
                                      widget.index = 0;
                                      score = 0;
                                      selectindex = null;
                                    });
                                    Navigator.pop(context);
                                  },
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: 100,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(15),
                                      color: Colors.black,
                                    ),
                                    child: Text(
                                      'restart',
                                      style: TextStyle(
                                        fontSize: 20,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }
                    selectindex = null;
                  });
                },
                child: Text(
                  qusetions.length - 1 > widget.index
                      ? 'N E X T'
                      : 'S u b m i t',
                  style: TextStyle(fontSize: 20),
                ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
