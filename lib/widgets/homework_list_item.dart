import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:homework_tracker_app/models/homework.dart';
import 'package:homework_tracker_app/bloc/homework_bloc.dart';

class HomeworkListItem extends StatelessWidget {
  final Homework hw;
  const HomeworkListItem({Key? key, required this.hw}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ListTile(
        leading: CircleAvatar(child: Text(hw.subject.isNotEmpty ? hw.subject[0].toUpperCase() : '?')),
        title: Text(
          hw.title,
          style: TextStyle(decoration: hw.completed ? TextDecoration.lineThrough : TextDecoration.none),
        ),
        subtitle: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(hw.subject),
          const SizedBox(height: 4),
          Text('Due: ${_formatDate(hw.dueDate)}'),
        ]),
        isThreeLine: true,
        trailing: Checkbox(
          value: hw.completed,
          onChanged: (_) => context.read<HomeworkBloc>().add(ToggleCompleteEvent(hw.id)),
        ),
      ),
    );
  }
}

String _formatDate(DateTime d) {
  return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}