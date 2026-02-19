import 'package:aeloiteprojecttest/data/models/noteModel.dart';
import 'package:aeloiteprojecttest/data/models/syncActionModel.dart';
import 'package:hive/hive.dart';

class LocalRepository {
  final Box notesBox = Hive.box('notes_box');
  final Box queueBox = Hive.box('sync_queue_box');

  void saveNote(Note note) {
    notesBox.put(note.id, note.toJson());
  }

  List<Note> getNotes() {
    return notesBox.values
        .map((e) => Note.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  void addToQueue(SyncAction action) {
    queueBox.put(action.id, action.toJson());
  }

  List<SyncAction> getQueue() {
    final actions = queueBox.values
        .map((e) => SyncAction.fromJson(Map<String, dynamic>.from(e)))
        .toList();

    actions.sort(
      (a, b) => a.payload['updatedAt'].compareTo(b.payload['updatedAt']),
    );

    return actions;
  }

  void removeFromQueue(String id) {
    queueBox.delete(id);
  }
}
