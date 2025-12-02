class Model {
  final String question;
  final Map<String, bool> answers;

  const Model({required this.question, required this.answers});
}

final List<Model> qusetions = [
  Model(
    question: "Which language is used to develop Flutter apps?",
    answers: {"Kotlin": false, "Dart": true, "Java": false, "Swift": false},
  ),
  Model(
    question: "What is the largest planet in our solar system?",
    answers: {"Earth": false, "Mars": false, "Jupiter": true, "Venus": false},
  ),
  Model(
    question: "Which one is a programming language?",
    answers: {"HTML": false, "CSS": false, "Python": true, "Photoshop": false},
  ),
  Model(
    question: "Who developed the Android operating system?",
    answers: {"Apple": false, "Microsoft": false, "Google": true, "IBM": false},
  ),
];
