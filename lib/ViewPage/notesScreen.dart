import 'package:aeloiteprojecttest/data/models/localRepo/localRepo.dart';
import 'package:aeloiteprojecttest/data/models/localRepo/noteRepo.dart';
import 'package:aeloiteprojecttest/data/models/noteModel.dart';
import 'package:aeloiteprojecttest/data/models/syncService.dart';
import 'package:flutter/material.dart';

class NotesScreen extends StatefulWidget {
  const NotesScreen({super.key});

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  // final noteRepo = NoteRepository(LocalRepository());

  List<Note> notes = [];
  late LocalRepository localRepository;
  late NoteRepository noteRepo;
  late SyncService syncService;
  @override
  void initState() {
    super.initState();

    // ✅ Create ONE shared instance
    localRepository = LocalRepository();

    noteRepo = NoteRepository(localRepository);
    syncService = SyncService(localRepository);

    loadNotes();
  }

  void loadNotes() {
    notes = noteRepo.localRepo.getNotes();
    setState(() {});
  }

  void addNote() async {
    print("Adding note...");
    noteRepo.addNoteOffline("New Note ${DateTime.now()}");
    loadNotes();

    print("Calling sync...");
    await syncService.sync();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Offline Notes")),
      floatingActionButton: FloatingActionButton(
        onPressed: addNote,
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, index) {
          final note = notes[index];
          return ListTile(
            title: Text(note.content),
            subtitle: Text(note.updatedAt.toString()),
          );
        },
      ),
    );
  }
}
