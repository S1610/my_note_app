import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_note_app/features/note/presentation/pages/deleted_note_page.dart';

import '../cubits/note_cubit.dart';
import '../cubits/note_state.dart';

class DeletePage extends StatefulWidget {
  const DeletePage({super.key});

  @override
  State<DeletePage> createState() => _DeletePageState();
}

class _DeletePageState extends State<DeletePage> {
  //fetch deleted notes when page is loaded
  void fetchDeletedNotes() {
    final noteCubit = context.read<NoteCubit>();
    noteCubit.fetchDeletedNotes();
  }

  @override
  void initState() {
    super.initState();
    fetchDeletedNotes();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delete Notes'),
      ),
      body: BlocBuilder<NoteCubit, NoteState>(
        builder: (context, state) {
          if (state is NoteLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if (state is NoteSuccess) {
            final notes = state.notes ?? [];
            if (notes.isEmpty) {
              return const Center(
                child: Text('No deleted notes available.'),
              );
            }
            return ListView.builder(
              itemCount: notes.length,
              itemBuilder: (context, index) {
                final note = notes[index];
                return GestureDetector(
                  onTap: () async{
                    print('Note tapped: ${note.noteid}');
                    await Navigator.push(
                      context
                      , MaterialPageRoute(
                        builder: (context) => DeletedNotePage(noteId: note.noteid, noteTitle: note.title, noteContent: note.content),
                        )
                      );
                    fetchDeletedNotes();
                  },
                  child: ListTile(
                    title: Text(note.title),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.restore_from_trash_outlined),
                          onPressed: () async {
                            await context.read<NoteCubit>().updateNote(note.noteid, note.title, note.content ?? '', false);
                            fetchDeletedNotes();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete_forever_outlined),
                          onPressed: () async {
                            await context.read<NoteCubit>().deleteNote(note.noteid);
                            fetchDeletedNotes();
                          },
                        ),
                      ],),
                  ),
                );
              },
            );
          } else if (state is NoteError) {
            return Center(
              child: Text('Error: ${state.message}'),
            );
          }
          return const Center(
            child: Text('No notes available.'),
          );
        },
    )
    );
  }
}