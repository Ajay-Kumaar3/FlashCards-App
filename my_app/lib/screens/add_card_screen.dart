import 'package:flutter/material.dart';
import '../models/flashcard.dart';

class AddCardScreen extends StatefulWidget {
  final Function(Flashcard) onAdd;

  const AddCardScreen({
    super.key,
    required this.onAdd,
  });

  @override
  State<AddCardScreen> createState() =>
      _AddCardScreenState();
}

class _AddCardScreenState
    extends State<AddCardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _questionController =
      TextEditingController();
  final _answerController =
      TextEditingController();
  final _imageController =
      TextEditingController();

  void saveCard() {
    if (_formKey.currentState!.validate()) {
      final newCard = Flashcard(
        question: _questionController.text,
        answer: _answerController.text,
        imageUrl: _imageController.text.isNotEmpty
            ? _imageController.text
            : null,
      );
      widget.onAdd(newCard);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Flashcard"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _questionController,
                decoration: const InputDecoration(
                  labelText: "Question",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                    ? "Enter a question"
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _answerController,
                decoration: const InputDecoration(
                  labelText: "Answer",
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                    value == null || value.isEmpty
                    ? "Enter an answer"
                    : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _imageController,
                decoration: const InputDecoration(
                  labelText:
                      "Image URL (optional)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveCard,
                child: const Text("Save"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
