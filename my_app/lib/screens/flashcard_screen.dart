import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../widgets/flashcard_widget.dart';
import 'add_card_screen.dart';

class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() =>
      _FlashcardScreenState();
}

class _FlashcardScreenState
    extends State<FlashcardScreen> {
  final List<Flashcard> flashcards = [];
  final PageController _pageController =
      PageController();
  int currentIndex = 0;

  void addFlashcard(Flashcard card) {
    setState(() {
      flashcards.add(card);
      currentIndex = flashcards.length - 1;
    });
    _pageController.jumpToPage(currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final hasCards = flashcards.isNotEmpty;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Flashcards"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => AddCardScreen(
                    onAdd: addFlashcard,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: hasCards
          ? Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: flashcards.length,
                    onPageChanged: (index) {
                      setState(
                        () =>
                            currentIndex = index,
                      );
                    },
                    itemBuilder: (context, index) {
                      return Padding(
                        padding:
                            const EdgeInsets.all(
                              16.0,
                            ),
                        child: FlashcardWidget(
                          flashcard:
                              flashcards[index],
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "${currentIndex + 1} of ${flashcards.length}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
              ],
            )
          : const Center(
              child: Text(
                "No flashcards yet.\nClick + to add one!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
            ),
    );
  }
}
