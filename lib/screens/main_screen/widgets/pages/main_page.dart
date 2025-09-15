import 'package:flutter/material.dart';
import 'package:music_app/controllers/main_screen_controller.dart';
import 'package:music_app/core/resources/texts/texts_manager.dart';
import 'package:music_app/screens/main_screen/widgets/custom_page_background.dart';
import 'package:music_app/screens/main_screen/widgets/pages/custom_search_box.dart';
import 'package:music_app/screens/main_screen/widgets/pages/custom_search_section.dart';
import 'package:music_app/screens/main_screen/widgets/pages/custom_text.dart';
import 'package:music_app/screens/main_screen/widgets/pages/recommended_lit_view.dart';
import 'package:music_app/screens/main_screen/widgets/pages/songs_list_view.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late MainScreenController _controller;
  @override
  void initState() {
    super.initState();
    _controller = MainScreenController();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomPageBackground(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 30,
                ),
                child: CustomSearchBox(
                  searchModeStream: _controller.searchModeStream,
                  onSuffixIconPressed: _controller.onTextBoxSuffixIconClicked,
                  onSearchBoxTap: _controller.onTextBoxClicked,
                  onSearchBoxChanged: _controller.onTextChanged,
                ),
              ),
              StreamBuilder<bool>(
                stream: _controller.searchModeStream,
                builder: (context, asyncSnapshot) {
                  return !asyncSnapshot.hasData || asyncSnapshot.data == false
                      ? SizedBox()
                      : CustomSearchSection(
                          title: TextsManager.title1,
                          onItemClicked: (index) =>
                              MainScreenController.goToMusicControlPage(
                                context,
                                index,
                              ),
                          searchStream: _controller.searchedSongsStream,
                        );
                },
              ),
              CustomText(data: TextsManager.title2),
              RecommendedLitView(
                onItemTap: (index) =>
                    MainScreenController.goToMusicControlPage(context, index),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTitle {}
