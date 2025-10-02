import 'package:english_words/english_words.dart';
import 'package:flutter/material.dart';
import 'package:myproject_01/model1.dart';

class WordGeneratorModel extends ChangeNotifier {
  var current = WordPair.random();
  List<WordPair> favourites = [];
  bool ispressed = false;
  Word? currentWord;

  getNext() {
    current = WordPair.random();
    currentWord = Word(word: current.asLowerCase, islike: false);
    notifyListeners();
  }

  addToList() {
    if (favourites.contains(current)) {
      favourites.remove(current);
    } else {
      favourites.add(current);
    }
    notifyListeners();
  }

  void toggleLike() {
    currentWord?.islike = !(currentWord?.islike ?? false);
    notifyListeners();
  }
}
