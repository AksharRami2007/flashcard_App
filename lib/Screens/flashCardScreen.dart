import 'package:flashcard_quiz_app/Model/flashCard_Model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:hive/hive.dart';
import 'package:sizer/sizer.dart';

class Flashcardscreen extends StatefulWidget {
  const Flashcardscreen({super.key});

  @override
  State<Flashcardscreen> createState() => _FlashcardscreenState();
}

class _FlashcardscreenState extends State<Flashcardscreen> {
  int currentCard = 0;
  bool showAnswer = false;
  final flashCardBox = Hive.box<FlashcardModel>("flashCardBox");

  TextEditingController questionController = TextEditingController();
  TextEditingController answerController = TextEditingController();

  void previousCard() {
    if (currentCard > 0) {
      setState(() {
        currentCard--;
        showAnswer = false;
      });
    }
  }

  void nextCard() {
    if (currentCard < flashCardBox.length - 1) {
      setState(() {
        currentCard++;
        showAnswer = false;
      });
    }
  }

  void addFlashCard() {
    if (questionController.text.isNotEmpty &&
        answerController.text.isNotEmpty) {
      final newCard = FlashcardModel(
        question: questionController.text,
        answer: answerController.text,
      );
      flashCardBox.add(newCard);
      questionController.clear();
      answerController.clear();
      setState(() {});
    }
  }

  void deleteSPlashCard() {
    flashCardBox.deleteAt(currentCard);
    if (currentCard > 0) {
      currentCard--;
    }
    setState(() {});
  }

  void updateFlashCard() {
    final updatedCard = FlashcardModel(
      question: questionController.text,
      answer: answerController.text,
    );
    flashCardBox.putAt(currentCard, updatedCard);
    questionController.clear();
    answerController.clear();
    setState(() {});
  }

  void editSplashCard() {
    questionController.text = flashCardBox.getAt(currentCard)!.question;
    answerController.text = flashCardBox.getAt(currentCard)!.answer;
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text('Add FlashCard', textAlign: TextAlign.center),
          content: SizedBox(
            height: 15.h,
            child: Column(
              children: [
                TextField(
                  controller: questionController,
                  decoration: InputDecoration(
                    hintText: 'Edit Question',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                SizedBox(height: 1.h),
                TextField(
                  controller: answerController,
                  decoration: InputDecoration(
                    hintText: 'Edit Answer',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    "Cancel",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    updateFlashCard();
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    "Update",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Color(0xFFF8F9FA),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                Container(
                  height: 30.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Stack(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () {
                              editSplashCard();
                            },
                            icon: Icon(
                              Icons.edit,
                              size: 4.h,
                              color: Colors.yellow,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              deleteSPlashCard();
                            },
                            icon: Icon(
                              Icons.delete,
                              size: 4.h,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              flashCardBox.getAt(currentCard)!.question,
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.w600,
                                color: Colors.black,
                              ),
                            ),
                            if (showAnswer)
                              Text(
                                flashCardBox.getAt(currentCard)!.answer,
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 3.h),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      showAnswer = !showAnswer;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                  ),
                  child: Text(
                    showAnswer ? "Hide Answer" : "Show Answer",
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),

                SizedBox(height: 3.h),
                LinearProgressIndicator(
                  value: (currentCard + 1) / (flashCardBox.length),
                  backgroundColor: Colors.redAccent,
                  minHeight: 1.h,
                  color: Colors.indigoAccent,
                ),
                SizedBox(height: 3.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton(
                      onPressed: previousCard,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigoAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Previous",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    ElevatedButton(
                      onPressed: nextCard,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Text(
                        "Next",
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 3.h),
                IconButton(
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text(
                            'Add FlashCard',
                            textAlign: TextAlign.center,
                          ),
                          content: SizedBox(
                            height: 15.h,
                            child: Column(
                              children: [
                                TextField(
                                  controller: questionController,
                                  decoration: InputDecoration(
                                    hintText: 'Add Question',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 1.h),
                                TextField(
                                  controller: answerController,
                                  decoration: InputDecoration(
                                    hintText: 'Add Answer',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          actions: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ElevatedButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  child: Text(
                                    "Cancel",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),

                                ElevatedButton(
                                  onPressed: () {
                                    addFlashCard();
                                    Navigator.pop(context);
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(15),
                                    ),
                                  ),
                                  child: Text(
                                    "Save",
                                    style: TextStyle(
                                      fontSize: 16.sp,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    );
                  },
                  icon: Icon(Icons.add, color: Colors.white),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: ContinuousRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
