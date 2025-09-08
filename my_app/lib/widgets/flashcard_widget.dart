import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class FlashcardWidget extends StatefulWidget {
  final Flashcard flashcard;

  const FlashcardWidget({
    super.key,
    required this.flashcard,
  });

  @override
  State<FlashcardWidget> createState() =>
      _FlashcardWidgetState();
}

class _FlashcardWidgetState
    extends State<FlashcardWidget> {
  bool showQuestion = true;

  void toggleCard() {
    setState(() {
      showQuestion = !showQuestion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: toggleCard,
      child: Card(
        elevation: 6,
        color: Colors.white, //
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children: [
              if (widget.flashcard.imageUrl !=
                  null)
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 16,
                  ),
                  child: Image.network(
                    widget.flashcard.imageUrl!,
                    height: 120,
                    fit: BoxFit.cover,
                    errorBuilder:
                        (
                          context,
                          error,
                          stackTrace,
                        ) {
                          return const Text(
                            "Image not found",
                          );
                        },
                  ),
                ),
              Text(
                showQuestion
                    ? widget.flashcard.question
                    : widget.flashcard.answer,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.black, //
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
