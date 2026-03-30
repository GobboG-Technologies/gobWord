import 'dart:html' as html;

class SoundManager {
  static void play(String path) {
    final audio = html.AudioElement(path)
      ..volume = 1.0
      ..autoplay = true;

    audio.play();
  }
}
