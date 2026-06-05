import 'dart:math';
import 'package:flutter/material.dart';

enum GuessResult { correct, veryLow, slightlyLow, veryHigh, slightlyHigh, burning, none }

class MagicNumberViewModel extends ChangeNotifier {
  // --- States ---
  late int _secretNumber;
  int _lives = 6;
  String _message = '¡Adivina el número! (1 - 50)';
  String _inputValue = '';
  bool _isGameOver = false;
  bool _hasWon = false;
  GuessResult _lastResult = GuessResult.none;

  // --- Getters ---
  int get lives => _lives;
  String get message => _message;
  String get inputValue => _inputValue;
  bool get isGameOver => _isGameOver;
  bool get hasWon => _hasWon;
  GuessResult get lastResult => _lastResult;

  // Exposed for the game-over reveal
  int get secretNumber => _secretNumber;

  MagicNumberViewModel() {
    _init();
  }

  void _init() {
    _secretNumber = Random().nextInt(50) + 1;
    _lives = 6;
    _message = '¡Adivina el número! (1 - 50)';
    _inputValue = '';
    _isGameOver = false;
    _hasWon = false;
    _lastResult = GuessResult.none;
  }

  // --- Actions ---
  void onInputChanged(String value) {
    _inputValue = value;
  }

  void submitGuess() {
    final guess = int.tryParse(_inputValue.trim());

    if (guess == null || guess < 1 || guess > 50) {
      _message = 'Por favor ingresa un número válido entre 1 y 50.';
      _lastResult = GuessResult.none;
      notifyListeners();
      return;
    }

    if (_isGameOver) return;

    final diff = guess - _secretNumber;

    if (diff == 0) {
      _hasWon = true;
      _isGameOver = true;
      _message = '¡Felicidades! ¡Le atinaste!';
      _lastResult = GuessResult.correct;
    } else {
      // Determine proximity hint
      if (diff <= -10) {
        _message = 'Muy bajo ⬇️  ¡Sube mucho el número!';
        _lastResult = GuessResult.veryLow;
      } else if (diff < 0 && diff >= -9 && diff <= -5) {
        _message = 'Un poco bajo ⬇️  Sube un poquito más.';
        _lastResult = GuessResult.slightlyLow;
      } else if (diff >= 10) {
        _message = 'Muy alto ⬆️  ¡Baja mucho el número!';
        _lastResult = GuessResult.veryHigh;
      } else if (diff > 0 && diff >= 5 && diff <= 9) {
        _message = 'Un poco alto ⬆️  Baja un poquito menos.';
        _lastResult = GuessResult.slightlyHigh;
      } else {
        _message = '¡Estás hirviendo! 🔥 Casi lo tienes';
        _lastResult = GuessResult.burning;
      }

      _lives--;

      if (_lives <= 0) {
        _isGameOver = true;
        _hasWon = false;
        _message = '¡Sin vidas! El número era $_secretNumber.';
      }
    }

    _inputValue = '';
    notifyListeners();
  }

  void resetGame() {
    _init();
    notifyListeners();
  }
}
