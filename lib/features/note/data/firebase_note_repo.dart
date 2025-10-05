import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_note_app/features/note/domain/entities/note_model.dart';

import '../domain/entities/repos/note_repo.dart';

class FirebaseNoteRepo implements NoteRepo{

  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;

  @override
  Future<Note?> addNote (String title, String content) async {
    try{
      // get current user
      User? user = firebaseAuth.currentUser;
      if (user == null) {
        throw Exception('No user logged in');
      }

      // create note
      Note newnote = Note(
        noteid: '',
        uid: user.uid,
        title: title,
        content: content, 
      );

      // convet note to json
      Map<String, dynamic> noteJson = newnote.toJson();

      // add note to firestore
      DocumentReference docRef = await firebaseFirestore.collection('notes').add(noteJson);

      //return new note
      return newnote;
    }

    catch (e) {
      throw Exception('Add note failed: $e');
    }
  }

  @override
  Future<void> deleteNote(String id) async {
    // delete note from firestore
    await firebaseFirestore.collection('notes').doc(id).delete();
  }

  @override
  Future<List<Note>?> getNotes() async {
    try {
      // get current user
      User? user = firebaseAuth.currentUser;
      if (user == null) {
        throw Exception('No user logged in');
      }

      // get notes from firestore
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection('notes')
          .where('uid', isEqualTo: user.uid)
          .where('isdeleted', isEqualTo: false) // filter out deleted notes
          .get();

      // check if notes are empty
      if (querySnapshot.docs.isEmpty) {
        return null;
      } else {
        // convert notes to list of Note
        List<Note> notes = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>?; // Add null check
          if (data != null) {
            return Note.fromJson(doc.id, data); // Pass doc.id
          } else {
            // Handle the case where doc.data() is null.  You could:
            // 1. Return null (and filter the list later)
            // 2. Throw an exception
            // 3. Return a default Note object
            return null; // Returning null for now
          }
        }).where((note) => note != null).cast<Note>().toList(); // Remove null notes

        //return notes
        return notes;
      }
    } catch (e) {
      print('Get notes failed: $e');
      return null;
    }
  }

  @override
  Future<Note?> updateNote(String id, String title, String content, bool isdeleted) {
    try{
      //get current user
      User? user = firebaseAuth.currentUser;

      if(user == null) {
        throw Exception('No user logged in');
      }

      // create updated note
      Note updatedNote = Note(
        noteid: id,
        uid: user.uid,
        title: title,
        content: content,
        isdeleted: isdeleted
      );

      // convert note to json
      Map<String, dynamic> noteJson = updatedNote.toJson();

      // update note in firestore
      firebaseFirestore.collection('notes').doc(id).update(noteJson);

      return Future.value(updatedNote);
  }
    catch (e) {
      throw Exception('Update note failed: $e');
    }
  }

  @override
  Future<List<Note>?> getDeletedNotes() async {
    try {
      // get current user
      User? user = firebaseAuth.currentUser;
      if (user == null) {
        throw Exception('No user logged in');
      }

      // get deleted notes from firestore
      QuerySnapshot querySnapshot = await firebaseFirestore
          .collection('notes')
          .where('uid', isEqualTo: user.uid)
          .where('isdeleted', isEqualTo: true) // filter out non-deleted notes
          .get();

      // check if notes are empty
      if (querySnapshot.docs.isEmpty) {
        return null;
      } else {
        // convert notes to list of Note
        List<Note> notes = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>?; // Add null check
          if (data != null) {
            return Note.fromJson(doc.id, data); // Pass doc.id
          } else {
            return null; // Handle the case where doc.data() is null
          }
        }).where((note) => note != null).cast<Note>().toList(); // Remove null notes

        //return notes
        return notes;
      }
    } catch (e) {
      print('Get deleted notes failed: $e');
      return null;
    }
  }

  @override
  Future<Note?> getNoteById(String id) async {
    try {
      // get note from firestore
      DocumentSnapshot docSnapshot = await firebaseFirestore.collection('notes').doc(id).get();

      if (!docSnapshot.exists) {
        return null;
      } else {
        final data = docSnapshot.data() as Map<String, dynamic>?; // Add null check
        if (data != null) {
          return Note.fromJson(docSnapshot.id, data); // Pass doc.id
        } else {
          return null; // Handle the case where doc.data() is null
        }
      }
    } catch (e) {
      print('Get note by ID failed: $e');
      return null;
    }
  }

}