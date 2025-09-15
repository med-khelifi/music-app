import 'package:flutter/material.dart';
import 'package:music_app/core/constants/songs_data.dart';
import 'package:music_app/screens/main_screen/widgets/pages/custom_list_recommended_item.dart';

class RecommendedLitView extends StatelessWidget {
  const RecommendedLitView({super.key,required this.onItemTap});
  final void Function(int) onItemTap;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.only(top:12),
      physics: NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (BuildContext context, int index) => 
      InkWell(
        child: CustomListRecommendedItem(
          songInfo: SongsData.recommendedSongs[index],
        ),
        onTap: () => onItemTap(index),
      ),
      separatorBuilder: (BuildContext context, int index) => SizedBox(height: 4,),
      itemCount: SongsData.recommendedSongs.length,
    );
  }
}