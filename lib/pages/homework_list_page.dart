import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:homework_tracker_app/bloc/homework_bloc.dart';
import 'package:homework_tracker_app/navigation/app_state.dart';
import 'package:homework_tracker_app/models/homework.dart';

class HomeworkListPage extends StatelessWidget {
  Widget build(BuildContext context) {
    final appState = Provider.of<AppState>(context, listen: false);


    return Scaffold(
      appBar: AppBar(title: const Text('Homework Tracker')),
      body: BlocBuilder<HomeworkBloc, HomeworkState>(builder: (context, state) {
        if (state.loading) return const Center(child: CircularProgressIndicator());


        if (state.items.isEmpty) {
          return Center(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              const Icon(Icons.menu_book, size: 56, color: Colors.grey),
              const SizedBox(height: 8),
              const Text('No homework yet', style: TextStyle(fontSize: 18, color: Colors.grey)),
            ]),
          );
        }


        return ListView.separated(
          padding: const EdgeInsets.all(12),
          itemCount: state.items.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final hw = state.items[index];
            return Dismissible(
              key: ValueKey(hw.id),
              direction: DismissDirection.endToStart,
              onDismissed: (_) {
                context.read<HomeworkBloc>().add(RemoveHomeworkEvent(hw.id));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Homework removed')));
              },
              background: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                color: Colors.red,
                child: const Align(alignment: Alignment.centerRight, child: Icon(Icons.delete, color: Colors.white)),
              ),
              child: Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(hw.subject.isNotEmpty ? hw.subject[0].toUpperCase() : '?'),
                  ),
                  title: Text(
                    hw.title,
                    style: TextStyle(
                      decoration: hw.completed ? TextDecoration.lineThrough : TextDecoration.none,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(hw.subject),
                      const SizedBox(height: 4),
                      Text('Due: ${_formatDate(hw.dueDate)}'),
                    ],
                  ),
                  isThreeLine: true,
                  trailing: Checkbox(
                    value: hw.completed,
                    onChanged: (_) {
                      context.read<HomeworkBloc>().add(ToggleCompleteEvent(hw.id));
                    },
                  ),
                ),
              ),
            );
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => appState.showAdd(),
        child: const Icon(Icons.add),
      ),
    );
  }
}

String _formatDate(DateTime d) {
  return '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}