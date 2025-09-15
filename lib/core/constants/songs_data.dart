import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/core/resources/audio/audio_manager.dart';
import 'package:music_app/core/resources/images/images_manager.dart';

class SongsData {
  static List<SongModel> recommendedSongs = [
    SongModel(index: 0,imagePath: ImagesManager.s1Pic, singerName: "Muhammed Loiq", songName: "Al-Ahzeb verses 35", liked: true,songPath: AudioManager.s1),
    SongModel(index: 1,imagePath: ImagesManager.s2Pic, singerName: "Ousama Al Waid", songName: "banet Souad", liked: true,songPath: AudioManager.s2),
    SongModel(index: 2,imagePath: ImagesManager.s3Pic, singerName: "Ousama Al Waid", songName: "Lamia", liked: true,songPath: AudioManager.s3),
    SongModel(index: 3,imagePath: ImagesManager.s4Pic, singerName: "Ousama Al Waid", songName: "Li aynayki", liked: true,songPath: AudioManager.s4),
    SongModel(index: 4,imagePath: ImagesManager.s5Pic, singerName: "Ousama Al Waid", songName: "Manalou Al 3oula", liked: true,songPath: AudioManager.s5),
  ];
}