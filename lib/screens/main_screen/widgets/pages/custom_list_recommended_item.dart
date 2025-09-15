import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:music_app/controllers/main_screen_controller.dart';
import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';

class CustomListRecommendedItem extends StatelessWidget {
  const CustomListRecommendedItem({super.key,required this.songInfo});
  final SongModel songInfo;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 30,
        backgroundImage:AssetImage(songInfo.imagePath)
        ),
      title: Text(songInfo.singerName,style: TextStyle(color:ColorsManager.whiteColor),),
      subtitle: Text(songInfo.songName,style: TextStyle(color:ColorsManager.whiteColor)),
      trailing: Icon(
        songInfo.liked ? 
        CupertinoIcons.heart_fill:
        CupertinoIcons.heart,
        color:songInfo.liked ? ColorsManager.redColor : ColorsManager.whiteColor
      ),
    );
  }
}