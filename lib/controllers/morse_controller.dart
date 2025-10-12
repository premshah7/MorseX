import 'package:morse_code/utils/exports.dart';

class MorseController extends GetxController {
  var inputText = ''.obs;
  var convertedText = ''.obs;
  var isMorseToText = false.obs;

  var conversationHistory = <Map<String, dynamic>>[].obs;

  void convert() {
    if (isMorseToText.value) {
      convertedText.value = MorseModel.toText(inputText.value);
    } else {
      convertedText.value = MorseModel.toMorse(inputText.value);
    }
  }

  void toggleMode() {
    isMorseToText.value = !isMorseToText.value;
    convertedText.value = '';
    inputText.value = '';
  }

  void addToHistory(Map<String, dynamic> item) {
    conversationHistory.insert(0, item);
  }

  void clearHistory() {
    conversationHistory.clear();
  }
}