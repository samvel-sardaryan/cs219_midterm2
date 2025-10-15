part of 'homework_bloc.dart';

abstract class HomeworkEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoadHomeworksEvent extends HomeworkEvent {}

class AddHomeworkEvent extends HomeworkEvent {
  final Homework homework;
  AddHomeworkEvent(this.homework);

  @override
  List<Object?> get props => [homework];
}

class ToggleCompleteEvent extends HomeworkEvent {
  final String id;
  ToggleCompleteEvent(this.id);

  @override
  List<Object?> get props => [id];
}

class RemoveHomeworkEvent extends HomeworkEvent {
  final String id;
  RemoveHomeworkEvent(this.id);

  @override
  List<Object?> get props => [id];
}