import 'dart:async';
import 'dart:math';
import 'package:audioplayers/audioplayers.dart';
import 'package:music_app/core/constants/songs_data.dart';

class AudioPlayerController {
  late int _index;
  get index => _index;
  static bool isAlreadyPlaying = false;

  late Random rand;

  static bool _isInLoop = true;
  static bool _isShuffled = true;

  late StreamController<bool> _songController;
  late Sink<bool> _sink;
  late Stream<bool> _stream;
  get stream => _stream;

  late StreamController<Duration> _songDurationController;
  late Sink<Duration?> _durationSink;
  late Stream<String> _durationStream;
  get durationStream => _durationStream;

  late Duration? _audioDuration;

  late StreamController<bool> _loopStreamController;
  late Sink<bool?> _loopSink;
  late Stream<bool> _loopStream;
  get loopStream => _loopStream;

  late StreamController<bool> _shuffleStreamController;
  late Sink<bool?> _shuffleSink;
  late Stream<bool> _shuffleStream;
  get shuffleStream => _shuffleStream;

  late StreamController<Duration> _sliderStreamController;
  late Sink<Duration?> _sliderSink;
  late Stream<double> _sliderStream;
  get sliderStream => _sliderStream;

  late StreamController<int> _songDetailStreamController;
  late Sink<int> _songDetailSink;
  late Stream<int> _songDetailsStream;
  get songDetailsStream => _songDetailsStream;

  static AudioPlayerController? _instance; // Holds the single instance
  static late AudioPlayer _audioPlayer;

  // Private constructor (only accessible inside this class)
  AudioPlayerController._internal({required int index}) {
    rand = Random();
    _index = index;

    _audioPlayer = AudioPlayer();
    _songController = StreamController();
    _sink = _songController.sink;
    _stream = _songController.stream.asBroadcastStream();

    _songDurationController = StreamController();
    _durationSink = _songDurationController.sink;
    _durationStream = _songDurationController.stream.asBroadcastStream().map(
      (d) => convertDurationToStringTime(d),
    );

    _sliderStreamController = StreamController();
    _sliderSink = _sliderStreamController.sink;
    _sliderStream = _sliderStreamController.stream.asBroadcastStream().map(
      (duration) => _convertDurationTDouble(duration),
    );

    _songDetailStreamController = StreamController();
    _songDetailSink = _songDetailStreamController.sink;
    _songDetailsStream = _songDetailStreamController.stream.asBroadcastStream();

    _loopStreamController = StreamController();
    _loopSink = _loopStreamController.sink;
    _loopStream = _loopStreamController.stream.asBroadcastStream();

    _shuffleStreamController = StreamController();
    _shuffleSink = _shuffleStreamController.sink;
    _shuffleStream = _shuffleStreamController.stream.asBroadcastStream();
  }

  factory AudioPlayerController({required int index}) {
    if (_instance == null) {
      _instance = AudioPlayerController._internal(index: index);
    } else {
      _instance!._index = index;
    }

    return _instance!;
  }

  /// Play the current song
  Future<Duration?> play() async {
    await _audioPlayer.play(
      AssetSource(SongsData.recommendedSongs[_index].songPath),
    );
    _songDetailSink.add(_index);
    _audioPlayer.onPositionChanged.listen((event) {
      _durationSink.add(event);
      _sliderSink.add(event);
    });

    _audioPlayer.onPlayerComplete.listen((event) {
      if (_isInLoop) {
        moveToNextSong();
      } else {
        isAlreadyPlaying = false;
      }
    });
    _audioDuration = await _audioPlayer.getDuration();
    _sink.add(isPlaying());
    _loopSink.add(_isInLoop);
    _shuffleSink.add(_isShuffled);

    isAlreadyPlaying = true;
    return _audioDuration;
  }

  /// English: Returns whether the player is currently playing
  bool isPlaying() => _audioPlayer.state == PlayerState.playing;

  /// English: Dispose the player to free up resources
  void dispose() {
    _audioPlayer.dispose();
    _instance = null; // Reset the instance if disposed
  }

  // void disposePlayingStatusController(){
  //   _songController.close();
  //   _sink.close();
  // }

  /// Move to the next song in the list
  void moveToNextSong() {
    if (_isShuffled) {
      shuffleSongs();
    } else {
      _index++;
      if (_index > SongsData.recommendedSongs.length - 1) {
        _index = 0;
      }
    }
    play();
  }

  void moveToPreviousSong() async {
    if (_isShuffled) {
      shuffleSongs();
    } else {
      _index--;
      if (_index < 0) {
        _index = SongsData.recommendedSongs.length - 1;
      }
    }
    await play();
  }

  void onStopResume() async {
    if (isPlaying()) {
      await _audioPlayer.pause();
      _sink.add(isPlaying());
    } else {
      await _audioPlayer.resume();
      _sink.add(isPlaying());
    }
  }

  String convertDurationToStringTime(Duration? duration) {
    if (duration == null) return "00:00:00";
    String seconds = duration.inSeconds
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    String minutes = duration.inMinutes
        .remainder(60)
        .toString()
        .padLeft(2, '0');
    String hours = duration.inHours.remainder(60).toString().padLeft(2, '0');

    return "${hours == "00" ? '' : '$hours:'}$minutes:$seconds";
  }

  double _convertDurationTDouble(Duration? duration) {
    if (duration == null || _audioDuration == null) return 0;
    int maxSeconds = _audioDuration!.inSeconds;
    int currentSeconds = duration.inSeconds;

    return currentSeconds / maxSeconds;
  }

  Duration _convertDoubleToDuration(double sliderValue) {
    if (_audioDuration == null) return Duration(seconds: 0);
    double seconds = _audioDuration!.inSeconds * sliderValue;
    return Duration(seconds: seconds.toInt());
  }

  void onSliderPositionChange(double sliderValue) =>
      _audioPlayer.seek(_convertDoubleToDuration(sliderValue));

  void onLoopClicked() {
    _isInLoop = !_isInLoop;
    _loopSink.add(_isInLoop);
    print(_isInLoop);
  }

  void onShuffledClicked() {
    _isShuffled = !_isShuffled;
    _shuffleSink.add(_isShuffled);
    print(_isShuffled);
  }

  void shuffleSongs() {
    int listLen = SongsData.recommendedSongs.length;

    int randomNumber;
    do {
      randomNumber = rand.nextInt(listLen);
    } while (_index == randomNumber);
    _index = randomNumber;
  }
}
