import 'package:flutter/material.dart';
import 'package:music_app/controllers/audio_player_controller.dart';
import 'package:music_app/controllers/main_screen_controller.dart';
import 'package:music_app/core/constants/songs_data.dart';
import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/screens/main_screen/widgets/custom_page_background.dart';
import 'package:music_app/screens/main_screen/widgets/pages/music_actions.dart';
import 'package:music_app/screens/main_screen/widgets/pages/music_bottom_bar.dart';
import 'package:music_app/screens/main_screen/widgets/pages/music_controller.dart';
import 'package:music_app/screens/main_screen/widgets/pages/song_controller_page_app_bar.dart';
import 'package:music_app/screens/main_screen/widgets/pages/song_info_card.dart';

class SongControllerPage extends StatefulWidget {
  const SongControllerPage({super.key});

  @override
  State<SongControllerPage> createState() => _SongControllerPageState();
}
class _SongControllerPageState extends State<SongControllerPage> {
  int? index;
  late AudioPlayerController audioPlayerController;
  late Future<Duration?> _playFuture;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      index = ModalRoute.of(context)!.settings.arguments as int;
      audioPlayerController = AudioPlayerController(index: index!);
      _playFuture = audioPlayerController.play();
      setState(() {}); // باش يعمل rebuild بعد ما يتحصّل على index
    });
  }

  @override
  void dispose() {
    //audioPlayerController.disposePlayingStatusController();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (index == null) {
      return Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: SongControllerPageAppBar(
        onBackArrowTap: () => MainScreenController.goBack(context),
      ),
      body: FutureBuilder(
        future: _playFuture,
        builder: (context, asyncSnapshot) {
          if (asyncSnapshot.connectionState != ConnectionState.done) {
            return Center(child: CircularProgressIndicator());
          } else {
            return CustomPageBackground(
              child: SafeArea(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      StreamBuilder<int>(
                        stream: audioPlayerController.songDetailsStream,
                        builder: (context, snapshot) {
                          return SongInfoCard(
                            info: SongsData.recommendedSongs[snapshot.data ?? index!],
                          );
                        },
                      ),
                      MusicController(
                        onLoopPressed: audioPlayerController.onLoopClicked,
                        onShufflePressed: audioPlayerController.onShuffledClicked,
                        loopStream: audioPlayerController.loopStream,
                        shuffleStream: audioPlayerController.shuffleStream,
                        durationStream: audioPlayerController.durationStream,
                        audioDuration: audioPlayerController
                            .convertDurationToStringTime(asyncSnapshot.data),
                        onPauseResumePressed: audioPlayerController.onStopResume,
                        stream: audioPlayerController.stream,
                        onNextButtonPressed: audioPlayerController.moveToNextSong,
                        onPreviousButtonPressed: audioPlayerController.moveToPreviousSong,
                        sliderStream: audioPlayerController.sliderStream,
                        onSliderPositionChanged: audioPlayerController.onSliderPositionChange,
                      ),
                      MusicActions(),
                      MusicBottomBar(),
                    ],
                  ),
                ),
              ),
            );
          }
        },
      ),
    );
  }
}