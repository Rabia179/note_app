import 'package:flutter/material.dart';

import 'add_edit_note_screen.dart';
import 'note_model.dart';
import 'note_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
List<Note> notes = [];
List<Note> filteredNotes = [];

final TextEditingController searchController =
TextEditingController();

@override
void initState() {
super.initState();
loadNotes();
}

Future<void> loadNotes() async {
notes = await NoteService.loadNotes();

setState(() {
filteredNotes = List.from(notes);
});
}

Future<void> saveNotes() async {
await NoteService.saveNotes(notes);
}

void searchNotes(String value) {
setState(() {
filteredNotes = notes.where((note) {
return note.title
.toLowerCase()
.contains(value.toLowerCase()) ||
note.description
.toLowerCase()
.contains(value.toLowerCase());
}).toList();
});
}

Future<void> addNote() async {
final result = await Navigator.push(
context,
MaterialPageRoute(
builder: (_) => const AddEditNoteScreen(),
),
);

if (result != null && result is Note) {
setState(() {
notes.insert(0, result);
filteredNotes = List.from(notes);
});

saveNotes();
}
}

Future<void> editNote(int index) async {
final result = await Navigator.push(
context,
MaterialPageRoute(
builder: (_) => AddEditNoteScreen(
note: filteredNotes[index],
),
),
);

if (result != null && result is Note) {
final originalIndex =
notes.indexOf(filteredNotes[index]);

setState(() {
notes[originalIndex] = result;
filteredNotes = List.from(notes);
});

saveNotes();
}
}

void deleteNote(int index) {    showDialog(
context: context,
builder: (context) => AlertDialog(
title: const Text("Delete Note"),
content: const Text(
"Are you sure you want to delete this note?",
),
actions: [
TextButton(
onPressed: () {
Navigator.pop(context);
},
child: const Text("Cancel"),
),
ElevatedButton(
onPressed: () {
final originalIndex =
notes.indexOf(filteredNotes[index]);

setState(() {
notes.removeAt(originalIndex);
filteredNotes = List.from(notes);
});

saveNotes();
Navigator.pop(context);
},
child: const Text("Delete"),
),
],
),
);
}

void toggleFavorite(int index) {
final originalIndex =
notes.indexOf(filteredNotes[index]);

setState(() {
notes[originalIndex].isFavorite =
!notes[originalIndex].isFavorite;

filteredNotes = List.from(notes);
});

saveNotes();
}

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(
title: const Text("My Notes"),
centerTitle: true,
),
floatingActionButton: FloatingActionButton(
onPressed: addNote,
child: const Icon(Icons.add),
),
body: Padding(
padding: const EdgeInsets.all(16),
child: Column(
children: [
TextField(
controller: searchController,
onChanged: searchNotes,
decoration: InputDecoration(
hintText: "Search Notes",
prefixIcon: const Icon(Icons.search),
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),
),
),

const SizedBox(height: 20),

Expanded(
child: filteredNotes.isEmpty
? const Center(
child: Text(
"No Notes Available",
style: TextStyle(
fontSize: 18,
),
),
)
: ListView.builder(
itemCount: filteredNotes.length,
itemBuilder: (context, index) {
final note =
filteredNotes[index];

return Card(
  color: Color(note.color),
margin: const EdgeInsets.only(
bottom: 12,
),
elevation: 3,
child: ListTile(
onTap: () {
editNote(index);
},                            contentPadding:
const EdgeInsets.all(16),

title: Text(
note.title,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

subtitle: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [

const SizedBox(height: 8),

Text(
note.description,
maxLines: 2,
overflow:
TextOverflow.ellipsis,
),

const SizedBox(height: 8),

Text(
note.date,
style: const TextStyle(
fontSize: 12,
color: Colors.grey,
),
),
],
),

leading: IconButton(
onPressed: () {
toggleFavorite(index);
},
icon: Icon(
note.isFavorite
? Icons.star
: Icons.star_border,
color: Colors.amber,
),
),

trailing: PopupMenuButton<String>(
onSelected: (value) {
if (value == "edit") {
editNote(index);
} else if (value ==
"delete") {
deleteNote(index);
}
},
itemBuilder: (context) => [
const PopupMenuItem(
value: "edit",
child: Text("Edit"),
),
const PopupMenuItem(
value: "delete",
child: Text("Delete"),
),
],
),
),
);
},
),
),
],
),
),    );
}
}