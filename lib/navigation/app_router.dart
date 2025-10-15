import 'package:flutter/material.dart';
import 'package:homework_tracker_app/navigation/app_state.dart';
import 'package:homework_tracker_app/pages/homework_list_page.dart';
import 'package:homework_tracker_app/pages/add_homework_page.dart';

class SimpleRouteInformationParser extends RouteInformationParser<AppPage> {
  @override
  Future<AppPage> parseRouteInformation(RouteInformation routeInformation) async {
    final uri = Uri.parse(routeInformation.location ?? '');
    if (uri.pathSegments.isNotEmpty && uri.pathSegments.first == 'add') return AppPage.add;
    return AppPage.home;
  }

  @override
  RouteInformation? restoreRouteInformation(AppPage configuration) {
    switch (configuration) {
      case AppPage.add:
        return const RouteInformation(location: '/add');
      case AppPage.home:
      default:
        return const RouteInformation(location: '/');
    }
  }
}

class SimpleRouterDelegate extends RouterDelegate<AppPage>
    with ChangeNotifier, PopNavigatorRouterDelegateMixin<AppPage> {
  final GlobalKey<NavigatorState> navigatorKey;
  final AppState appState;

  SimpleRouterDelegate(this.appState) : navigatorKey = GlobalKey<NavigatorState>() {
    appState.addListener(notifyListeners);
  }

  @override
  AppPage get currentConfiguration => appState.page;

  @override
  Widget build(BuildContext context) {
    final pages = <Page>[];
    pages.add(MaterialPage(key: const ValueKey('HomePage'), child: HomeworkListPage()));
    if (appState.showingAdd) {
      pages.add(const MaterialPage(key: ValueKey('AddPage'), child: AddHomeworkPage()));
    }

    return Navigator(
      key: navigatorKey,
      pages: pages,
      onPopPage: (route, result) {
        if (!route.didPop(result)) return false;
        appState.showHome();
        return true;
      },
    );
  }

  @override
  Future<void> setNewRoutePath(AppPage configuration) async {
    switch (configuration) {
      case AppPage.add:
        appState.showAdd();
        break;
      case AppPage.home:
      default:
        appState.showHome();
        break;
    }
  }
}