import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';


import 'package:homework_tracker_app/navigation/app_router.dart';
import 'package:homework_tracker_app/navigation/app_state.dart';
import 'package:homework_tracker_app/repository/homework_repository.dart';
import 'package:homework_tracker_app/bloc/homework_bloc.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final repo = HomeworkRepository(prefs);


  runApp(MultiProvider(
    providers: [
      Provider<HomeworkRepository>(create: (_) => repo),
      ChangeNotifierProvider<AppState>(create: (_) => AppState()),
    ],
    child: const AppBootstrap(),
  ));
}


class AppBootstrap extends StatelessWidget {
  const AppBootstrap({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final repo = Provider.of<HomeworkRepository>(context, listen: false);
    final appState = Provider.of<AppState>(context, listen: false);


    return RepositoryProvider.value(
      value: repo,
      child: BlocProvider(
        create: (_) => HomeworkBloc(repository: repo),
        child: MyApp(appState: appState),
      ),
    );
  }
}


class MyApp extends StatelessWidget {
  final AppState appState;
  const MyApp({Key? key, required this.appState}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    final delegate = SimpleRouterDelegate(appState);
    final parser = SimpleRouteInformationParser();


    return MaterialApp.router(
      title: 'Homework Tracker',
      theme: ThemeData(useMaterial3: false, primarySwatch: Colors.indigo),
      routerDelegate: delegate,
      routeInformationParser: parser,
    );
  }
}