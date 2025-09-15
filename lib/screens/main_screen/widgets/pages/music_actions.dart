import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';

class MusicActions extends StatelessWidget {
  const MusicActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 65,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: ShapeDecoration(
        color: ColorsManager.searchBoxFillColorWithOpacity,
        shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.all(Radius.circular(12))
      )),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(CupertinoIcons.heart,color:ColorsManager.whiteColor),
                Text("Like",style: TextStyle(fontSize: 12,color:ColorsManager.whiteColor),)
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.playlist_play,color:ColorsManager.whiteColor),
                Text("Playlist",style: TextStyle(fontSize: 12,color:ColorsManager.whiteColor))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(CupertinoIcons.arrow_down_doc_fill,color:ColorsManager.whiteColor),
                Text("Download",style: TextStyle(fontSize: 12,color:ColorsManager.whiteColor))
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.more_vert,color:ColorsManager.whiteColor),
                Text("More",style: TextStyle(fontSize: 12,color:ColorsManager.whiteColor))
              ],
            ),
          ),
        ],
      ),
    );
  }
}