import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_note_app/features/note/presentation/components/my_textform.dart';
import 'package:my_note_app/features/note/presentation/components/my_titlefield.dart';

import '../cubits/note_cubit.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController contentController = TextEditingController();

  void addNote() async {
    final String title = titleController.text.trim();
    final String? content = contentController.text.trim();

    final noteCubit = context.read<NoteCubit>();
    if (title.isNotEmpty) {
      // Add note logic here
      await noteCubit.addNote(title, content ?? "");
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter all title field"),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Note'),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () {
              addNote();
              Navigator.pop(context); // Close the dialog
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            MyTitlefield(controller: titleController),
            const SizedBox(height: 16.0),
            Expanded(child: MyTextFormField(controller: contentController),
            )
          ],
        ),
      )
    );
  }
}