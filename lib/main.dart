import 'package:flashcard_quiz_app/Data/flashCard_list.dart';
import 'package:flashcard_quiz_app/Model/flashCard_Model.dart';
import 'package:flashcard_quiz_app/Screens/flashCardScreen.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:sizer/sizer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(FlashcardModelAdapter());
  var box = await Hive.openBox<FlashcardModel>("flashCardBox");
  if (box.isEmpty) {
    for (var card in flashCards) {
      box.add(card);
    }
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, screenType) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Flashcardscreen(),
        );
      },
    );
  }
}
