import 'package:morse_code/utils/exports.dart';

class MorseModel {
  static const Map<String, String> _textToMorse = {
    'A': '.-',    'B': '-...',  'C': '-.-.',
    'D': '-..',   'E': '.',     'F': '..-.',
    'G': '--.',   'H': '....',  'I': '..',
    'J': '.---',  'K': '-.-',   'L': '.-..',
    'M': '--',    'N': '-.',    'O': '---',
    'P': '.--.',  'Q': '--.-',  'R': '.-.',
    'S': '...',   'T': '-',     'U': '..-',
    'V': '...-',  'W': '.--',   'X': '-..-',
    'Y': '-.--',  'Z': '--..',
    '0': '-----', '1': '.----', '2': '..---',
    '3': '...--', '4': '....-', '5': '.....',
    '6': '-....', '7': '--...', '8': '---..',
    '9': '----.', ' ': '/'
  };

  static Map<String, String> get morseToText =>
      _textToMorse.map((k, v) => MapEntry(v, k));

  static String toMorse(String input) {
    return input.toUpperCase().split('').map((char) {
      return _textToMorse[char] ?? '';
    }).join(' ');
  }

  static String toText(String morse) {
    return morse.split(' ').map((code) {
      return morseToText[code] ?? '';
    }).join('');
  }

  static Future<void> vibrateMorseCode(String morse) async {
    if (morse.isEmpty) return;
    if (await Vibration.hasVibrator() ?? false) {
      List<int> pattern = [];
      for (var char in morse.trim().split('')) {
        if (char == '.') {
          pattern.add(100);
        } else if (char == '-') {
          pattern.add(300);
        } else if (char == ' ') {
          pattern.add(0);
        }
        pattern.add(100);
      }
      Vibration.vibrate(pattern: pattern);
    }
  }

  static Future<void> playMorseSound(String morse) async {
    if (morse.isEmpty) return;
    final player = AudioPlayer();
    for (var char in morse.trim().split('')) {
      if (char == '.') {
        await player.play(AssetSource('audio/dot.mp3'));
        await Future.delayed(const Duration(milliseconds: 100));
      } else if (char == '-') {
        await player.play(AssetSource('audio/dot.mp3'));
        await Future.delayed(const Duration(milliseconds: 800));
      } else if (char == ' ') {
        await Future.delayed(const Duration(milliseconds: 400));
      }
    }
    await player.dispose();
  }
}
