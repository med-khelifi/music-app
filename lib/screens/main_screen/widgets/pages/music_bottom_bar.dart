import 'package:flutter/material.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';
import 'package:music_app/core/resources/images/images_manager.dart';

class MusicBottomBar extends StatelessWidget {
  const MusicBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:  20,vertical: 40),
      child: Container(
        width: 550,
        padding: EdgeInsets.all(4),
        decoration: ShapeDecoration(shape: RoundedRectangleBorder(
                  borderRadius: const BorderRadiusGeometry.all(Radius.circular(12))
                ),color: ColorsManager.searchBoxFillColorWithOpacity
                ),
        child: Column(
          mainAxisSize:MainAxisSize.min ,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Up Next",style: TextStyle(
                  fontSize: 12,
                  color:ColorsManager.whiteColor
                ),
              ),
              Container(
                decoration: ShapeDecoration(shape: RoundedRectangleBorder(
                  borderRadius: const BorderRadiusGeometry.all(Radius.circular(5))
                ),
                color: ColorsManager.searchBoxFillColor
                ),
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text("Queue",style: TextStyle(
                    fontSize: 12,
                    color: ColorsManager.whiteColor
                  )
                ),
                Icon(Icons.arrow_forward_ios,color:ColorsManager.whiteColor,size: 12,)
                    ],
                  ),
                ),
              )
              ],
            ),
            ListTile(
              contentPadding: EdgeInsets.all(0),
              leading: Card(
                child: Image(
                  height: 50,
                  width: 50,
                  fit: BoxFit.fill,
                  image: AssetImage(ImagesManager.onboardingScreenImage)),
              ),
                title: Text("Sing Me To Sleep",style: TextStyle(color: ColorsManager.whiteColor)),
                subtitle: Text("Alan Walker",style: TextStyle(color: ColorsManager.whiteColor),),
                trailing: Icon(Icons.skip_next,color:ColorsManager.whiteColor,size: 36,),
            )
          ],
        ),
      ),
    );
  }
}