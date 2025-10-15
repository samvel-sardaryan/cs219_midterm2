import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:homework_tracker_app/models/homework.dart';
import 'package:homework_tracker_app/repository/homework_repository.dart';


part 'homework_event.dart';
part 'homework_state.dart';


class HomeworkBloc extends Bloc<HomeworkEvent, HomeworkState> {
  final HomeworkRepository repository;


  HomeworkBloc({required this.repository}) : super(const HomeworkState(items: [], loading: true)) {
    on<LoadHomeworksEvent>(_onLoad);
    on<AddHomeworkEvent>(_onAdd);
    on<ToggleCompleteEvent>(_onToggle);
    on<RemoveHomeworkEvent>(_onRemove);


    add(LoadHomeworksEvent());
  }


  Future<void> _onLoad(LoadHomeworksEvent event, Emitter<HomeworkState> emit) async {
    emit(state.copyWith(loading: true));
    final list = await repository.loadHomeworks();
    emit(state.copyWith(items: list, loading: false));
  }


  Future<void> _onAdd(AddHomeworkEvent event, Emitter<HomeworkState> emit) async {
    final newList = List<Homework>.from(state.items)..add(event.homework);
    emit(state.copyWith(items: newList));
    await repository.saveHomeworks(newList);
  }


  Future<void> _onToggle(ToggleCompleteEvent event, Emitter<HomeworkState> emit) async {
    final newList = state.items.map((h) {
      if (h.id == event.id) return h.copyWith(completed: !h.completed);
      return h;
    }).toList();
    emit(state.copyWith(items: newList));
    await repository.saveHomeworks(newList);
  }


  Future<void> _onRemove(RemoveHomeworkEvent event, Emitter<HomeworkState> emit) async {
    final newList = state.items.where((h) => h.id != event.id).toList();
    emit(state.copyWith(items: newList));
    await repository.saveHomeworks(newList);
  }
}