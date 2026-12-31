import 'dart:io';

import 'choir_api.dart';
import 'recording_store.dart';

/// Sends the recordings made on this phone. Called when the app opens,
/// when the network comes back and every 15 minutes in the background.
class UploadQueue {
  UploadQueue(this._store, this._api, this._log);

  final RecordingStore _store;
  final ChoirApi _api;
  final void Function(String message) _log;
  bool _running = false;

  Future<void> sendAll() async {
    if (_running) return;
    _running = true;
    try {
      for (final recording in await _store.waiting()) {
        final file = File(recording.path);
        if (!file.existsSync()) {
          await _store.setState(recording.id, RecordingState.missing);
          continue;
        }
        final bytes = await file.readAsBytes();
        await _api.upload(recording.id, bytes);
        await _store.setState(recording.id, RecordingState.sent);
      }
    } catch (error) {
      _log('upload run stopped: $error');
    } finally {
      _running = false;
    }
  }
}
