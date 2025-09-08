class Flashcard {
  final String question;
  final String answer;
  final String? imageUrl;

  Flashcard({
    required this.question,
    required this.answer,
    this.imageUrl,
  });
}
