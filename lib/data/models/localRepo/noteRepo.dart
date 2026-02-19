import 'package:aeloiteprojecttest/data/models/localRepo/localRepo.dart';
import 'package:aeloiteprojecttest/data/models/noteModel.dart';
import 'package:aeloiteprojecttest/data/models/syncActionModel.dart';
import 'package:uuid/uuid.dart';

class NoteRepository {
  final LocalRepository localRepo;

  NoteRepository(this.localRepo);

  void addNoteOffline(String content) {
    final noteId = const Uuid().v4();

    final note = Note(
      id: noteId,
      content: content,
      liked: false,
      updatedAt: DateTime.now(),
    );

    // 1️⃣ Save locally (instant UI update)
    localRepo.saveNote(note);

    // 2️⃣ Add to sync queue
    final action = SyncAction(
      id: const Uuid().v4(),
      type: "add_note",
      payload: note.toJson(),
      retryCount: 0,
      idempotencyKey: noteId, // prevents duplicates
    );

    localRepo.addToQueue(action);
  }
}
