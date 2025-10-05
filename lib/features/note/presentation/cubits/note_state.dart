import '../../domain/entities/note_model.dart';

abstract class NoteState {}

//initial
class NoteInitial extends NoteState {}

//loading
class NoteLoading extends NoteState {}

//success with list of notes
class NoteSuccess extends NoteState {
  final List<Note>? notes;

  NoteSuccess(this.notes);
}

//success with single note
class NoteOperationSuccess extends NoteState {
  final Note? note;

  NoteOperationSuccess(this.note);
}

//error
class NoteError extends NoteState {
  final String message;

  NoteError(this.message);
}