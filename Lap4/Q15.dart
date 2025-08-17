abstract class Translatable {
  String translate(String text);
}

class EnglishTranslator implements Translatable {
  @override
  String translate(String text) {
    return 'English: $text';
  }
}

class ArabicTranslator implements Translatable {
  @override
  String translate(String text) {
    return 'Arabic: $text';
  }
}

class SpanishTranslator implements Translatable {
  @override
  String translate(String text) {
    return 'Spanish: $text';
  }
}

void main() {
  final translator = EnglishTranslator();
  print(translator.translate('Hello'));
  final translator2 = ArabicTranslator();
  print(translator2.translate('مرحبا'));
  final translator3 = SpanishTranslator();
  print(translator3.translate('Hola'));
}
