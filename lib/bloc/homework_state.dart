part of 'homework_bloc.dart';

class HomeworkState extends Equatable {
  final List<Homework> items;
  final bool loading;

  const HomeworkState({required this.items, this.loading = false});

  HomeworkState copyWith({List<Homework>? items, bool? loading}) {
    return HomeworkState(items: items ?? this.items, loading: loading ?? this.loading);
  }

  @override
  List<Object?> get props => [items, loading];
}