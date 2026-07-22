import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'note_model.dart';

class NoteService {
  static const String notesKey = "notes";

  // Save Notes
  static Future<void> saveNotes(List<Note> notes) async {
    final prefs = await SharedPreferences.getInstance();

    List<String> notesList = notes
        .map((note) => jsonEncode(note.toMap()))
        .toList();

    await prefs.setStringList(notesKey, notesList);
  }

  // Load Notes
  static Future<List<Note>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();

    List<String> notesList = prefs.getStringList(notesKey) ?? [];

    return notesList
        .map((note) => Note.fromMap(jsonDecode(note)))
        .toList();
  }
}