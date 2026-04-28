import '../models/question.dart';

final Map<String, List<Question>> allQuestions = {
  'ai': [
    const Question(
      question: 'What does AI stand for?',
      options: ['Automated Intelligence', 'Artificial Intelligence', 'Advanced Interface', 'Automated Interface'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which algorithm is commonly used for classification in ML?',
      options: ['Dijkstra', 'Quick Sort', 'Decision Tree', 'Merge Sort'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What is a neural network inspired by?',
      options: ['Computer circuits', 'Human brain', 'DNA structure', 'Solar system'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What is "overfitting" in machine learning?',
      options: ['Model is too simple', 'Model performs well on all data', 'Model memorizes training data and fails on new data', 'Model has no bias'],
      correctIndex: 2,
    ),
    const Question(
      question: 'Which programming language is most commonly used for AI/ML?',
      options: ['Java', 'C++', 'Python', 'Ruby'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What is the purpose of a loss function in ML?',
      options: ['Speed up training', 'Measure prediction error', 'Increase accuracy directly', 'Reduce dataset size'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What is "supervised learning"?',
      options: ['Learning without any labels', 'Learning with labeled training data', 'Reinforcement-based learning', 'Unsupervised clustering'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What does NLP stand for?',
      options: ['Neural Learning Protocol', 'Natural Language Processing', 'Network Logic Program', 'None of the above'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which of the following is NOT a type of machine learning?',
      options: ['Supervised', 'Unsupervised', 'Reinforcement', 'Compiled'],
      correctIndex: 3,
    ),
    const Question(
      question: 'What is a "training dataset" used for?',
      options: ['To test final model performance', 'To deploy the model to production', 'To teach the model patterns', 'To visualize model outputs'],
      correctIndex: 2,
    ),
  ],

  'py': [
    const Question(
      question: 'What is the output of print(type(3.14))?',
      options: ["<class 'int'>", "<class 'float'>", "<class 'str'>", "<class 'num'>"],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which keyword is used to define a function in Python?',
      options: ['function', 'func', 'def', 'fn'],
      correctIndex: 2,
    ),
    const Question(
      question: 'How do you create an empty list in Python?',
      options: ['list = {}', 'list = ()', 'list = []', 'list = <>'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What does the len() function return?',
      options: ['Sum of elements', 'Length of the object', 'Type of the object', 'None'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which symbol is used for single-line comments in Python?',
      options: ['//', '/* */', '#', '--'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What is the output of 2 ** 3?',
      options: ['6', '8', '9', '5'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which Python module handles regular expressions?',
      options: ['sys', 'os', 're', 'math'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What does "pip" stand for?',
      options: ['Python Interface Package', 'Pip Installs Packages', 'Package Install Python', 'None of the above'],
      correctIndex: 1,
    ),
    const Question(
      question: 'How do you open a file in read mode in Python?',
      options: ["open('file', 'w')", "open('file', 'r')", "open('file', 'a')", "open('file', 'x')"],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which statement is used to handle exceptions in Python?',
      options: ['catch', 'handle', 'try/except', 'error/fix'],
      correctIndex: 2,
    ),
  ],

  'fl': [
    const Question(
      question: 'What programming language is Flutter built on?',
      options: ['Kotlin', 'Swift', 'Dart', 'Java'],
      correctIndex: 2,
    ),
    const Question(
      question: 'Which widget is typically the entry point of a Flutter app?',
      options: ['Scaffold', 'Container', 'MaterialApp', 'StatelessWidget'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What is a StatefulWidget in Flutter?',
      options: ['A widget with no state', 'A widget with mutable state', 'A layout-only widget', 'A navigation widget'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which method builds the UI in a Flutter widget?',
      options: ['init()', 'render()', 'build()', 'create()'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What does "hot reload" do in Flutter?',
      options: ['Fully restarts the app', 'Clears all state', 'Injects updated code without a full restart', 'Rebuilds the APK'],
      correctIndex: 2,
    ),
    const Question(
      question: 'Which widget arranges its children horizontally?',
      options: ['Column', 'Row', 'Stack', 'GridView'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What is the purpose of setState() in Flutter?',
      options: ['Navigate to a new screen', 'Update widget state and trigger rebuild', 'Initialize variables', 'Handle async calls'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which file manages Flutter project dependencies?',
      options: ['build.gradle', 'package.json', 'pubspec.yaml', 'Podfile'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What is Navigator.push() used for in Flutter?',
      options: ['Pop the current screen', 'Navigate to a new screen', 'Refresh the current screen', 'Close the app'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which widget provides a standard app layout with AppBar and body?',
      options: ['Container', 'AppBar', 'Scaffold', 'MaterialApp'],
      correctIndex: 2,
    ),
  ],

  'cpp': [
    const Question(
      question: 'What is the correct signature for the main function in C++?',
      options: ['def main():', 'void main()', 'int main()', 'start main()'],
      correctIndex: 2,
    ),
    const Question(
      question: 'Which operator is used to access members via a pointer?',
      options: ['.', '->', '::', '*'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What does "cout" do in C++?',
      options: ['Takes input from user', 'Outputs data to the console', 'Declares a variable', 'Loops through an array'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which header file is needed for standard I/O in C++?',
      options: ['<stdio.h>', '<string>', '<iostream>', '<vector>'],
      correctIndex: 2,
    ),
    const Question(
      question: 'What is a pointer in C++?',
      options: ['A simple value type', 'A variable that stores a memory address', 'An array type', 'A function parameter'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What does OOP stand for?',
      options: ['Object Oriented Programming', 'Open Operator Protocol', 'Output Object Procedure', 'None of the above'],
      correctIndex: 0,
    ),
    const Question(
      question: 'Which symbol is used for single-line comments in C++?',
      options: ['#', '//', '/* */', '--'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What is a constructor in C++?',
      options: ['A destructor method', 'A special method called when an object is created', 'A static method only', 'A global function'],
      correctIndex: 1,
    ),
    const Question(
      question: 'What does "endl" do in C++?',
      options: ['Ends the program', 'Inserts a newline and flushes the buffer', 'Deletes last output', 'None of the above'],
      correctIndex: 1,
    ),
    const Question(
      question: 'Which symbol is used for class inheritance in C++?',
      options: ['extends', 'implements', 'inherits', ':'],
      correctIndex: 3,
    ),
  ],
};
