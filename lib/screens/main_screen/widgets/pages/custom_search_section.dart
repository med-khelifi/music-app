import 'package:flutter/material.dart';
import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';
import 'package:music_app/screens/main_screen/widgets/pages/custom_text.dart';
import 'package:music_app/screens/main_screen/widgets/pages/songs_list_view.dart';

class CustomSearchSection extends StatelessWidget {
  const CustomSearchSection({
    super.key,
    required this.title,
    required this.onItemClicked,
    required this.searchStream,
  });
  final String title;
  final void Function(int) onItemClicked;
  final Stream<List<SongModel>> searchStream;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomText(data: title),
        StreamBuilder<List<SongModel>>(
          stream: searchStream,
          builder: (context, asyncSnapshot) {
            return !asyncSnapshot.hasData || asyncSnapshot.data!.isEmpty
                ? Center(
                    child: Text(
                      "No Songs Found!",
                      style: TextStyle(color: ColorsManager.whiteColor),
                    ),
                  )
                : SongsListView(
                    items: asyncSnapshot.data!,
                    onItemClicked: onItemClicked,
                  );
          },
        ),
      ],
    );
  }
}
