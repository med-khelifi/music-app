import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:music_app/core/constants/songs_data.dart';
import 'package:music_app/core/models/recommended_song.dart';
import 'package:music_app/core/resources/routes/routes_names.dart';
import 'package:music_app/screens/main_screen/widgets/pages/main_page.dart';


class MainScreenController {
  static List<Widget> bottomNavigationBarIcons = [
    Icon(size: 30,Icons.menu),
    Icon(size: 30,Icons.home_outlined),
    Icon(size: 30,CupertinoIcons.heart),
    Icon(size: 30,Icons.menu_sharp),
    Icon(size: 30,Icons.settings),
  ];
  static List<Widget> bottomNavigationBarPages = [
    Center(child: Text("Page 1"),),
    MainPage(),
    Center(child: Text("Page 3"),),
    Center(child: Text("Page 4"),),
    Center(child: Text("Page 5"),),
  ];
  late List<SongModel> _searchedList;
  static void goToMusicControlPage(BuildContext context,int index){
    Navigator.pushNamed(context, RoutesNames.musicControlScreen,arguments: index);
  }
  static void goBack(BuildContext context){
    Navigator.pop(context);
  }

  late bool _isSearchTextBoxClicked;
  late StreamController<bool> _searchModeStreamController;
  late Sink<bool> _searchModeSink;
  late Stream<bool> _searchModeStream;
  get searchModeStream =>_searchModeStream;


  late StreamController<List<SongModel>> _searchedSongsStreamController;
  late Sink<List<SongModel>> _searchedSongsSink;
  late Stream<List<SongModel>> _searchedSongsStream;
  get searchedSongsStream =>_searchedSongsStream;

  MainScreenController(){
    _searchedList = [];
  _isSearchTextBoxClicked = false;
  _searchModeStreamController = StreamController();
  _searchModeSink = _searchModeStreamController.sink;
  _searchModeStream = _searchModeStreamController.stream.asBroadcastStream();
  _searchModeSink.add(_isSearchTextBoxClicked);

  _searchedSongsStreamController = StreamController();
  _searchedSongsSink = _searchedSongsStreamController.sink;
  _searchedSongsStream = _searchedSongsStreamController.stream.asBroadcastStream();
  }
  
  void onTextBoxClicked(){
    _isSearchTextBoxClicked = true;
    _searchModeSink.add(_isSearchTextBoxClicked);
  }
  void onTextBoxSuffixIconClicked(){
    _isSearchTextBoxClicked = false;
    _searchModeSink.add(_isSearchTextBoxClicked);
  }

  void onTextChanged(String value){
    _searchedList.clear();
    _searchedList = SongsData.recommendedSongs.where((s) => s.songName.contains(value)).toList();
    _searchedSongsSink.add(_searchedList);
  }
}