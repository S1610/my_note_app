import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_note_app/features/note/presentation/cubits/note_state.dart';
import '../../domain/entities/note_model.dart';
import '../../domain/entities/repos/note_repo.dart';

class NoteCubit extends Cubit<NoteState> {
  final NoteRepo noteRepo;

  NoteCubit(this.noteRepo) : super(NoteInitial());

  // fetch notes
  Future<void> fetchNotes() async {
    try {
      emit(NoteLoading());
      final List<Note>? notes = await noteRepo.getNotes();
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  // fetch deleted notes
  Future<void> fetchDeletedNotes() async {
    try {
      emit(NoteLoading());
      final List<Note>? notes = await noteRepo.getDeletedNotes();
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  // add note
  Future<void> addNote(String title, String content) async {
    try {
      emit(NoteLoading());
      await noteRepo.addNote(title, content);
      final notes = await noteRepo.getNotes();
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  // delete note
  Future<void> deleteNote(String id) async {
    try {
      emit(NoteLoading());
      await noteRepo.deleteNote(id);
      final notes = await noteRepo.getNotes();
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  // update note
  Future<void> updateNote(String id, String title, String content, bool isdeleted) async {
    try {
      emit(NoteLoading());
      await noteRepo.updateNote(id, title, content, isdeleted);
      final notes = await noteRepo.getNotes();
      emit(NoteSuccess(notes));
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

  // get note by id
  Future<Note?> getNoteById(String id) async {
    try {
      emit(NoteLoading());
      final note = await noteRepo.getNoteById(id);
      emit(NoteOperationSuccess(note));
      return note;
    } catch (e) {
      emit(NoteError(e.toString()));
    }
  }

}