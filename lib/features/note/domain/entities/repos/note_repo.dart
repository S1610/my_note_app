import '../note_model.dart';

abstract class NoteRepo {
  Future<Note?> addNote(String title, String content);
  Future<Note?> updateNote(String id, String title, String content, bool isdeleted);
  Future<void> deleteNote(String id);
  Future<List<Note>?> getNotes();
  Future<List<Note>?> getDeletedNotes();
  Future<Note?> getNoteById(String id);
}