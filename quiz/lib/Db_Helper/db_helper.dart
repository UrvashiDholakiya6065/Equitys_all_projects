import 'package:quiz/Quiz_Model/quiz_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
  final List<QuizModel> quizList = <QuizModel>[
    QuizModel(
      question: '. What is Flutter?',
      options: [
        'A. Flutter is an open-source backend development framework ',
        'B. Flutter is an open-source UI toolkit ',
        'C. Flutter is an open-source programming language for cross-platform applications ',
        'D. Flutters is a DBMS toolkit ',
      ],
      correctAnswer: 'B. Flutter is an open-source UI toolkit ',
    ),
    QuizModel(
      question:
          '. Who developed the Flutter Framework and continues to maintain it today? ',
      options: ['A. Facebook ', 'B. Microsoft ', 'C. Google ', 'D. Oracle '],
      correctAnswer: 'C. Google ',
    ),
    QuizModel(
      question:
          '. Which programming language is used to build Flutter applications? ',
      options: ['A. Kotlin ', 'B. Dart ', 'C. Java ', 'D. Go '],
      correctAnswer: 'B. Dart ',
    ),
    QuizModel(
      question: '. How many types of widgets are there in Flutter? ',
      options: ['A. 2 ', 'B. 4 ', 'C. 6 ', 'D. 8+ '],
      correctAnswer:
          'A. 2 ',
    ),
    QuizModel(
      question:
          '. When building for iOS, Flutter is restricted to an __ compilation strategy ',
      options: [
        'A. AOT (ahead-of-time) ',
        'B. JIT (Just-in-time) ',
        'C. Transcompilation ',
        'D. Recompilation ',
      ],
      correctAnswer: 'A. AOT (ahead-of-time) ',
    ),
    QuizModel(
      question: '. A sequence of asynchronous Flutter events is known as a: ',
      options: ['A. Flow ', 'B. Current ', 'C. Stream ', 'D. Series '],
      correctAnswer: 'C. Stream ',
    ),
    QuizModel(
      question:
          '. Access to a cloud database through Flutter is available through which service? ',
      options: [
        'A. SQLite ',
        'B. Firebase Database ',
        'C. NOSQL ',
        'D. MYSQL ',
      ],
      correctAnswer: 'B. Firebase Database ',
    ),
    QuizModel(
      question:
          '. What are some key advantages of Flutter over alternate frameworks? ',
      options: [
        'A. Rapid cross-platform application development and debugging tools ',
        'B. Future-proofed technologies and UI resources ',
        'C. Strong supporting tools for application development and launch ',
        'D. All of the above ',
      ],
      correctAnswer: 'D. All of the above ',
    ),
    QuizModel(
      question:
          '. What element is used as an identifier for components when programming in Flutter? ',
      options: ['A. Widgets ', 'B. Keys ', 'C. Elements ', 'D. Serial '],
      correctAnswer: 'B. Keys ',
    ),
    QuizModel(
      question:
          '. What type of test can examine your code as a complete system? ',
      options: [
        'A. Unit tests ',
        'B. Widget tests ',
        'C. Integration Tests ',
        'D. All of the above ',
      ],
      correctAnswer: 'C. Integration Tests ',
    ),
    QuizModel(
      question:
          '. What type of Flutter animation allows you to represent real-world behavior? ',
      options: [
        'A. Physics-based ',
        'B. Maths-based ',
        'C. Graph-based ',
        'D. Sim-based ',
      ],
      correctAnswer: 'A. Physics-based ',
    ),
    QuizModel(
      question:
          '. True or false: Flutter boasts improved runtime performance over most application frameworks. ',
      options: ['A. True ', 'B. False '],
      correctAnswer: 'A. True ',
    ),
    QuizModel(
      question:
          '. What command would you use to compile your Flutter app in release mode? ',
      options: [
        'A. Flutter--release ',
        'B. Flutter build --release ',
        'C. Flutter run --release ',
        'D. Flutter run release ',
      ],
      correctAnswer: 'C. Flutter run --release ',
    ),
    QuizModel(
      question:
          '. Which function will return the widgets attached to the screen as a root of the widget tree to be rendered on screen? ',
      options: ['A. main() ', 'B. runApp() ', 'C. container() ', 'D. root() '],
      correctAnswer: 'B. runApp() ',
    ),

    QuizModel(
      question:
          '. True or false: an experienced Flutter developer doesnt need to know platform native languages or tools to build apps. ',
      options: ['A. True ', 'B. False '],
      correctAnswer: 'B. False ',
    ),
    QuizModel(
      question:
          '. What is the key configuration file used when building a Flutter project? ',
      options: [
        'A. pubspec.yaml ',
        'B. pubspec.xml ',
        'C. config.html ',
        'D. root() ',
      ],
      correctAnswer: 'A. pubspec.yaml ',
    ),
    QuizModel(
      question:
          '. Which component allows us to specify the distance between widgets on the screen?  ',
      options: ['A. SafeArea ', 'B. SizedBox ', 'C. table ', 'D. AppBar '],
      correctAnswer: 'B. SizedBox ',
    ),
    QuizModel(
      question:
          '. Which widget type allows you to modify its appearance dynamically according to user input? ',
      options: ['A. Stateful widget ', 'B. Stateless widget '],
      correctAnswer: 'A. Stateful widget ',
    ),
    QuizModel(
      question:
          '. What command would you run to verify your Flutter install and ensure your environment is set up correctly? ',
      options: [
        'A. Flutter run ',
        'B. Flutter build ',
        'C. Flutter doctor ',
        'D. Flutter help ',
      ],
      correctAnswer: 'C. Flutter doctor ',
    ),
    QuizModel(
      question:
          '. Which release mode will not contain any debugging data when run? ',
      options: ['A. Profile ', 'B. Debug ', 'C. Release ', 'D. Test '],
      correctAnswer: 'C. Release ',
    ),
    QuizModel(
      question:
          '. What language is Flutters rendering engine primarily written in? ',
      options: ['A. Kotlin ', 'B. C++ ', 'C. Dart ', 'D. Java '],
      correctAnswer: 'B. C++ ',
    ),
    QuizModel(
      question:
          '. What is a drawback of Flutter that might lead you to choose another solution? ',
      options: [
        'A. Non-native looking application UI ',
        'B. Large application footprint ',
        'C. A relatively unproven framework and language ',
        'D. All of the above ',
      ],
      correctAnswer: 'D. All of the above ',
    ),
    QuizModel(
      question:
          '. True or False: Flutter supports desktop application development. ',
      options: ['A. True ', 'B. False '],
      correctAnswer: 'A. True ',
    ),
    QuizModel(
      question:
          '. What widget would you use for repeating content in Flutter? ',
      options: [
        'A. ExpandedView ',
        'B. ListView ',
        'C. Stack ',
        'D. ArrayView ',
      ],
      correctAnswer: 'B. ListView ',
    ),
    QuizModel(
      question:
          '. True or False: Flutter teams are inherently more difficult to manage because the framework is so new. ',
      options: ['A. True ', 'B. False '],
      correctAnswer: 'B. False ',
    ),
  ];

  static final DbHelper instance = DbHelper._internal();

  factory DbHelper() => instance;

  DbHelper._internal();

  static Database? _database;

  Future<Database> get dataBase async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final path = join(await getDatabasesPath(), 'quizs2.db');
    await deleteDatabase(path);
    return await openDatabase(path, version: 1, onCreate: _createDatabase);
  }

  Future<void> _createDatabase(Database db, int version) async {
    await db.execute(
      'CREATE TABLE IF NOT EXISTS quizs2 (id INTEGER PRIMARY KEY, question TEXT, options TEXT , correctAnswer TEXT)',
    );
    for (var quiz in quizList) {
      await db.insert('quizs2', quiz.toJson());
      print("Inserttttt:------------${quiz.question}");
    }
  }

  Future<List<QuizModel>> readQuestion() async {
    Database db = await dataBase;

    final List<Map<String, dynamic>> maps = await db.query('quizs2');
    return maps.map((q) => QuizModel.fromJson(q)).toList();
  }
}
