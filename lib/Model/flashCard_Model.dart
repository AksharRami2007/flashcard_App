import 'package:hive_flutter/hive_flutter.dart';
part 'flashCard_Model.g.dart';

@HiveType(typeId: 0)
class FlashcardModel {
  @HiveField(0)
  String question;
  @HiveField(1)
  String answer;
  FlashcardModel({required this.question, required this.answer});
}
