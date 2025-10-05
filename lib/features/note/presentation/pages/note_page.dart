import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_note_app/features/note/presentation/components/my_textform.dart';
import 'package:my_note_app/features/note/presentation/components/my_titlefield.dart';

import '../cubits/note_cubit.dart';
import '../cubits/note_state.dart';

class NotePage extends StatefulWidget {
  final String? noteId;
  const NotePage({super.key, 
  required this.noteId});

  @override
  State<NotePage> createState() => _NotePageState();
}

class _NotePageState extends State<NotePage> {
  late final TextEditingController titleController = TextEditingController();
  late final TextEditingController contentController = TextEditingController();
  late FocusNode _titleFocusNode = FocusNode();
  late FocusNode _contentFocusNode = FocusNode();
  bool isEdited = false;

  void fetchNote() async {
    final noteId = widget.noteId;
    if(noteId != null){
      final noteCubit = context.read<NoteCubit>();
      final note = await noteCubit.getNoteById(noteId);
      if(note != null){
        titleController.text = note.title;
        contentController.text = note.content ?? '';
      }
    }
  }

  void updateNote(String id, bool deleted) async {
    final String updatedTitle = titleController.text.trim();
    final String updatedContent = contentController.text.trim();
    final bool isdeleted = deleted;
    if (updatedTitle.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please enter all title field"),
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }
    else{
      final noteCubit = context.read<NoteCubit>();
      await noteCubit.updateNote(id, updatedTitle, updatedContent, isdeleted);
      fetchNote();
    }
  }

  void deleteNote(String id) async {
    final noteCubit = context.read<NoteCubit>();
    await noteCubit.updateNote(id, titleController.text, contentController.text, true);
  }


  void _onTitleFocusChange(){
      setState(() {
        isEdited = _titleFocusNode.hasFocus;
        titleController.text = titleController.text;
      });
  }

  void _onContentFocusChange(){
      setState(() {
        isEdited = _contentFocusNode.hasFocus;
      });
  }


  @override
  void initState() {
    super.initState();
    _titleFocusNode = FocusNode();
    _contentFocusNode = FocusNode();  
    fetchNote();
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
    contentController.dispose();
    _titleFocusNode.removeListener(_onTitleFocusChange);
    _titleFocusNode.dispose();
    _contentFocusNode.removeListener(_onContentFocusChange);
    _contentFocusNode.dispose();
    
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('Note'),
        actions: [
          isEdited ? IconButton(
            color: Theme.of(context).colorScheme.inversePrimary,
            icon: Icon(Icons.check),
            onPressed: () {
              final noteId = widget.noteId;
              if(noteId != null){
                updateNote(noteId, false);
                FocusScope.of(context).unfocus();
              }
            },
            ) : Container(),
          IconButton(onPressed: (){
            final noteId = widget.noteId;
            if(noteId != null){
              deleteNote(noteId);
              Navigator.of(context).pop();
            }
          }, icon: Icon(Icons.delete))
        ],
      ),
      body: BlocBuilder<NoteCubit, NoteState>(
        builder: (context, state) {
          if(state is NoteLoading){
            return const Center(child: CircularProgressIndicator(),);
          } else if(state is NoteError){
            return Center(child: Text(state.message),);
          } else if(state is NoteOperationSuccess){
            final note = state.note;
            if(note == null){
              return const Center(child: Text('Note not found'),);
            }
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MyTitlefield(controller: titleController, focusNode: _titleFocusNode..addListener(_onTitleFocusChange)),
                  const SizedBox(height: 8,),
                  Expanded(child: MyTextFormField(controller: contentController, focusNode: _contentFocusNode..addListener(_onContentFocusChange))),
                ],
              ),
            );
          } else {
            return const Center(child: Text('No note data'),);
          }
        },
      ),
    );
  }
}