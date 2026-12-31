enum RecordingState { waiting, sent, missing }

class Recording {
  const Recording(this.id, this.path, this.state);

  final String id;
  final String path;
  final RecordingState state;
}

abstract class RecordingStore {
  /// Recordings in state [RecordingState.waiting], oldest first.
  Future<List<Recording>> waiting();

  Future<void> setState(String id, RecordingState state);
}

/// Text under each recording in the list.
String stateLabel(RecordingState state) => switch (state) {
      RecordingState.waiting => 'Waiting to upload',
      RecordingState.sent => 'Uploaded',
      RecordingState.missing => 'No longer on this phone',
    };
