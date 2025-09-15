import 'package:flutter/material.dart';
import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';

class CustomListCard extends StatelessWidget {
  const CustomListCard({super.key, required this.song});
  final SongModel song;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Image(
            height: 150,
            width: 150,
            fit: BoxFit.cover,
            image: AssetImage(song.imagePath),
          ),
        ),
        Text(
          song.songName,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: ColorsManager.whiteColor,
          ),
        ),
        Text(
          song.singerName,
          overflow: TextOverflow.ellipsis,
          maxLines: 2,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: ColorsManager.whiteColor,
          ),
        ),
      ],
    );
  }
}
