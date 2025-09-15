import 'package:flutter/material.dart';
import 'package:music_app/core/resources/colors/colors_manager.dart';
import 'package:music_app/core/resources/texts/texts_manager.dart';

class CustomSearchBox extends StatelessWidget {
  const CustomSearchBox({
    super.key,
    required this.searchModeStream,
    required this.onSuffixIconPressed,
    required this.onSearchBoxTap,
    required this.onSearchBoxChanged,
  });
  final Stream<bool> searchModeStream;
  final void Function() onSuffixIconPressed;
  final void Function() onSearchBoxTap;
  final void Function(String) onSearchBoxChanged;
  @override
  Widget build(BuildContext context) {
    return TextField(
      style: TextStyle(color: ColorsManager.whiteColor),
      enabled: true,
      textAlignVertical: TextAlignVertical.center,
      onChanged: onSearchBoxChanged,
      onTap: onSearchBoxTap,
      decoration: InputDecoration(
        hint: Text(
          TextsManager.searchBoxHint,
          style: TextStyle(color: ColorsManager.whiteColor),
        ),
        prefixIcon: Icon(
          Icons.search,
          color: ColorsManager.whiteColor,
          size: 30,
        ),
        suffixIcon: StreamBuilder(
          stream: searchModeStream,
          builder: (context, asyncSnapshot) {
            return SizedBox(
              child: !asyncSnapshot.hasData || asyncSnapshot.data == true
                  ? IconButton(
                      icon: Icon(
                        Icons.close,
                        color: ColorsManager.redColor,
                        size: 30,
                      ),
                      onPressed: onSuffixIconPressed,
                    )
                  : null,
            );
          },
        ),
        contentPadding: EdgeInsets.all(8),
        filled: true,
        fillColor: ColorsManager.searchBoxFillColor,
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.searchBoxFillColor),
          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.searchBoxFillColor),
          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.searchBoxFillColor),
          borderRadius: const BorderRadius.all(Radius.circular(50.0)),
        ),
      ),
    );
  }
}
