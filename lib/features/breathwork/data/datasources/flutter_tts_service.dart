import 'package:flutter_tts/flutter_tts.dart';

abstract class FlutterTtsService {
  Future<void> speak(String text);
  Future<void> stop();
}

class FlutterTtsServiceImpl implements FlutterTtsService {
  final FlutterTts _flutterTts = FlutterTts();

  FlutterTtsServiceImpl() {
    _flutterTts.setLanguage('en-US');
    _flutterTts.setSpeechRate(0.4);
    _flutterTts.setPitch(1.0);
    _flutterTts.setVolume(0.7);
  }

  @override
  Future<void> speak(String text) async {
    try {
      print(_flutterTts);
      print("speak ---: $text");
      await _flutterTts.speak(text);
    } catch (e) {
      print("Error speaking: $e");
    }
  }

  @override
  Future<void> stop() async {
    await _flutterTts.stop();
  }
}
