import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_note_app/features/note/presentation/pages/add_page.dart';
import 'package:my_note_app/features/note/presentation/pages/setting_page.dart';

import '../../../auth/presentation/cubits/auth_cubit.dart';
import '../cubits/note_cubit.dart';
import '../cubits/note_state.dart'; // Import NoteState
import '../../domain/entities/note_model.dart';
import 'delete_page.dart';
import 'note_page.dart'; // Import Note model

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  //fetch notes when page is loaded
  void fetchNotes() async{
    final noteCubit = context.read<NoteCubit>();
    await noteCubit.fetchNotes();
  }

  
  @override
  void initState() {
    super.initState();
    fetchNotes();
  }

  //UI Build
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        leading: IconButton(
          icon: const Icon(Icons.settings_outlined),
          onPressed: () async {
            // Navigate to settings page
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SettingPage(),
              ),
            );
            fetchNotes(); // Refresh notes after returning
          },
          ),
        actions: [
          IconButton(
            icon: Icon(Icons.delete_sweep_outlined),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const DeletePage(),
                ),
              );
              fetchNotes();
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh), 
            onPressed: fetchNotes),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              context.read<AuthCubit>().logout();
            },
          ),
        ],
      ),
      body: BlocBuilder<NoteCubit, NoteState>(
        // Use BlocBuilder
        builder: (context, state) {
          if (state is NoteLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is NoteSuccess) {
            final List<Note>? notes = state.notes;
            return _buildNoteList(notes); // Build the list of notes
          } else if (state is NoteError) {
            return Center(child: Text('Error: ${state.message}'));
          } else {
            return const Center(
              child: Text('No notes available.'),
            ); // Initial state
          }
        },
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () async{
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AddPage(),
                ),
              );
              fetchNotes(); // Refresh notes after returning
            },
            child: const Icon(Icons.add),
          ),
        ],
      ),
    );
  }

  Widget _buildNoteList(List<Note?>? notes) {
    if (notes == null || notes.isEmpty) {
      return const Center(child: Text('No notes available.'));
    }

    return ListView.builder(
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        if (note == null) {
          return const SizedBox.shrink(); // Handle null notes gracefully
        }
        return GestureDetector(
          onTap: () async {
            print('Note tapped: ${note.title}');
            await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => NotePage(noteId: note.noteid),
              ),
            );
            fetchNotes(); // Refresh notes after returning
          },
          child: Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(note.title),
              ),
          ),
        );
      },
    );
  }
}
