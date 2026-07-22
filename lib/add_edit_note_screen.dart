import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'note_model.dart';

class AddEditNoteScreen extends StatefulWidget {
  final Note? note;

  const AddEditNoteScreen({
    super.key,
    this.note,
  });

  @override
  State<AddEditNoteScreen> createState() =>
      _AddEditNoteScreenState();
}

class _AddEditNoteScreenState
    extends State<AddEditNoteScreen> {

late TextEditingController titleController;
late TextEditingController descriptionController;

bool isFavorite = false;

Color selectedColor = Colors.white;

final List<Color> colors = [
Colors.white,
Colors.yellow.shade100,
Colors.green.shade100,
Colors.blue.shade100,
Colors.pink.shade100,
Colors.orange.shade100,
Colors.purple.shade100,
];


@override
void initState() {
super.initState();

titleController = TextEditingController(
text: widget.note?.title ?? '',
);

descriptionController = TextEditingController(
text: widget.note?.description ?? '',
);

isFavorite =
widget.note?.isFavorite ?? false;

selectedColor = Color(
widget.note?.color ?? 0xFFFFFFFF,
);
}


@override
void dispose() {
titleController.dispose();
descriptionController.dispose();
super.dispose();
}


void saveNote() {

if (titleController.text.trim().isEmpty ||
descriptionController.text.trim().isEmpty) {

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text(
"Please fill all fields",
),
),
);

return;
}


final note = Note(
title: titleController.text.trim(),
description:
descriptionController.text.trim(),
date: DateFormat(
"dd MMM yyyy hh:mm a",
).format(DateTime.now()),
isFavorite: isFavorite,
color: selectedColor.value,
);


Navigator.pop(
context,
note,
);
}


@override
Widget build(BuildContext context) {
return Scaffold(

appBar: AppBar(
title: Text(
widget.note == null
? "Add Note"
: "Edit Note",
),
centerTitle: true,

actions: [

IconButton(
onPressed: () {

setState(() {
isFavorite = !isFavorite;
});

},

icon: Icon(
isFavorite
? Icons.star
: Icons.star_border,
),
),

],
),      body: Padding(
padding: const EdgeInsets.all(20),
child: SingleChildScrollView(
child: Column(
children: [

TextField(
controller: titleController,
decoration: InputDecoration(
labelText: "Title",
hintText: "Enter note title",
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),
),
),

const SizedBox(height: 20),


TextField(
controller: descriptionController,
maxLines: 8,
decoration: InputDecoration(
labelText: "Description",
hintText:
"Write your note here...",
alignLabelWithHint: true,
border: OutlineInputBorder(
borderRadius:
BorderRadius.circular(12),
),
),
),


const SizedBox(height: 25),


const Align(
alignment: Alignment.centerLeft,
child: Text(
"Choose Color",
style: TextStyle(
fontSize: 17,
fontWeight: FontWeight.bold,
),
),
),


const SizedBox(height: 10),


Wrap(
spacing: 12,
children: colors.map((color) {

return GestureDetector(

onTap: () {

setState(() {
selectedColor = color;
});

},


child: CircleAvatar(
radius: 20,
backgroundColor: color,

child:
selectedColor.value ==
color.value
? const Icon(
Icons.check,
color:
Colors.black,
)
: null,
),

);

}).toList(),
),


const SizedBox(height: 35),              SizedBox(
    width: double.infinity,
    height: 55,

    child: ElevatedButton.icon(

      onPressed: saveNote,

      icon: const Icon(
        Icons.save,
      ),

      label: Text(
        widget.note == null
            ? "Save Note"
            : "Update Note",

        style: const TextStyle(
          fontSize: 18,
        ),
      ),

    ),
  ),

],
),
),
),
);
}
}