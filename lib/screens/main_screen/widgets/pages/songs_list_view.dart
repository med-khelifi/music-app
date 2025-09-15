import 'package:flutter/material.dart';
import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/screens/main_screen/widgets/pages/custom_list_card.dart';

class SongsListView extends StatelessWidget {
  const SongsListView({
    super.key,
    required this.items,
    required this.onItemClicked,
    
  });
  final List<SongModel> items;
  final void Function(int) onItemClicked;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 20),
      child: SizedBox(
        height: 201,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          separatorBuilder: (BuildContext context, int index) =>
              SizedBox(width:5),
          itemBuilder: (BuildContext context, int index) => InkWell(
            onTap:() => onItemClicked(items[index].index),
            child: CustomListCard(song: items[index]),
          ),
          itemCount: items.length,
        ),
      ),
    );
  }
}
