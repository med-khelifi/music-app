import 'package:flutter/material.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';

class MusicController extends StatelessWidget {
  const MusicController({
    super.key,
    required this.onNextButtonPressed,
    required this.stream,
    required this.onPauseResumePressed,
    required this.onPreviousButtonPressed,
    required this.audioDuration,
    required this.durationStream,
    required this.sliderStream,
    required this.onSliderPositionChanged,
    required this.shuffleStream,
    required this.loopStream,
    required this.onLoopPressed,
    required this.onShufflePressed,
  });

  final VoidCallback onNextButtonPressed;
  final VoidCallback onLoopPressed;
  final VoidCallback onShufflePressed;
  final VoidCallback onPreviousButtonPressed;
  final VoidCallback onPauseResumePressed;
  final Stream<bool> stream;
  final Stream<String> durationStream;
  final Stream<double> sliderStream;
  final String audioDuration;
  final void Function(double) onSliderPositionChanged;
  final Stream shuffleStream;
  final Stream loopStream;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 25.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              StreamBuilder(
                stream: shuffleStream,
                builder: (context, asyncSnapshot) {
                  return IconButton(
                    onPressed: onShufflePressed,
                    icon: Icon(
                      Icons.shuffle_outlined,
                      color: asyncSnapshot.data == true
                          ? ColorsManager.blueAccentColor
                          : ColorsManager.whiteColor,
                    ),
                  );
                },
              ),
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      ColorsManager.searchBoxFillColor,
                      ColorsManager.lightPurpleColor,
                    ],
                  ),
                ),
                child: IconButton(
                  alignment: Alignment.center,
                  onPressed: onPreviousButtonPressed,
                  icon: Icon(
                    Icons.skip_previous,
                    color: ColorsManager.whiteColor,
                  ),
                ),
              ),
              StreamBuilder(
                stream: stream,
                builder: (context, asyncSnapshot) {
                  return CircleAvatar(
                    backgroundColor: ColorsManager.searchBoxFillColor,
                    radius: 28,
                    child: IconButton(
                      onPressed: onPauseResumePressed,
                      icon: Icon(
                        asyncSnapshot.data == true
                            ? Icons.pause
                            : Icons.play_arrow,
                        color: ColorsManager.whiteColor,
                        size: 32,
                      ),
                    ),
                  );
                },
              ),
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [
                      ColorsManager.searchBoxFillColor,
                      ColorsManager.lightPurpleColor,
                    ],
                  ),
                ),
                child: IconButton(
                  alignment: Alignment.center,
                  onPressed: onNextButtonPressed,
                  icon: Icon(Icons.skip_next, color: ColorsManager.whiteColor),
                ),
              ),
              StreamBuilder(
                stream: loopStream,
                builder: (context, asyncSnapshot) {
                  return IconButton(
                    onPressed: onLoopPressed,
                    icon: Icon(
                      Icons.loop_sharp,
                      color: asyncSnapshot.data == true
                          ? ColorsManager.blueAccentColor
                          : ColorsManager.whiteColor,
                    ),
                  );
                },
              ),
            ],
          ),
          StreamBuilder(
            stream: sliderStream,
            builder: (context, asyncSnapshot) {
              return Slider(
                padding: EdgeInsets.only(top: 20, right: 20, left: 20),
                value: asyncSnapshot.data ?? 0,
                onChanged: onSliderPositionChanged,
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 20.0, left: 20.0, bottom: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                StreamBuilder(
                  stream: durationStream,
                  builder: (context, asyncSnapshot) {
                    return Text(
                      asyncSnapshot.data ?? "00:00",
                      style: TextStyle(color: ColorsManager.searchBoxFillColor),
                    );
                  },
                ),
                Spacer(),
                Text(
                  audioDuration,
                  style: TextStyle(color: ColorsManager.searchBoxFillColor),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
