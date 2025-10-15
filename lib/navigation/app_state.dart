import 'package:flutter/foundation.dart';

enum AppPage { home, add }

class AppState extends ChangeNotifier {
  AppPage _page = AppPage.home;

  AppPage get page => _page;
  bool get showingAdd => _page == AppPage.add;

  void showHome() {
    _page = AppPage.home;
    notifyListeners();
  }

  void showAdd() {
    _page = AppPage.add;
    notifyListeners();
  }
}