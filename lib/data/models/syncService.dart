import 'package:aeloiteprojecttest/data/models/localRepo/localRepo.dart';
import 'package:aeloiteprojecttest/data/models/noteModel.dart';
import 'package:aeloiteprojecttest/data/models/syncActionModel.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SyncService {
  final LocalRepository localRepo;
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  SyncService(this.localRepo);

  Future<void> sync() async {
    final queue = localRepo.getQueue();

    print("[SYNC] Queue size: ${queue.length}");

    for (var action in queue) {
      try {
        if (action.type == "add_note") {
          await _handleAddNote(action);
        }

        localRepo.removeFromQueue(action.id);
        print("[SYNC] Success: ${action.type}");
      } catch (e) {
        print("[SYNC] Failed: ${action.type}");

        if (action.retryCount == 0) {
          await Future.delayed(Duration(seconds: 2));

          final retryAction = SyncAction(
            id: action.id,
            type: action.type,
            payload: action.payload,
            retryCount: 1,
            idempotencyKey: action.idempotencyKey,
          );

          localRepo.addToQueue(retryAction);
        }
      }
    }
  }

  Future<void> _handleAddNote(SyncAction action) async {
    final note = Note.fromJson(action.payload);

    final doc = firestore.collection("notes").doc(note.id);

    final snapshot = await doc.get();

    if (snapshot.exists &&
        snapshot.data()?['idempotencyKey'] == action.idempotencyKey) {
      return; // already applied
    }

    await doc.set({...note.toJson(), 'idempotencyKey': action.idempotencyKey});
  }
}
