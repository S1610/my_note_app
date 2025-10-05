import 'package:flutter/material.dart';

class DeletedNotePage extends StatelessWidget {
  final String noteId;
  final String noteTitle;
  final String? noteContent;
  const DeletedNotePage({super.key, required this.noteId, required this.noteTitle, this.noteContent});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Deleted Note'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(noteTitle, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
            Expanded(
              child: Text(
                noteContent ?? '', 
                style: const TextStyle(fontSize: 16), 
                ),
              ),
          ],
        ),
      ),
    );
  }
}