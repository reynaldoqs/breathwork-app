# Breathwork Session Records - Clean Architecture

## Overview

This module provides persistent storage for breathwork session data following clean architecture principles.

## Architecture Separation

### Feature Layer (`/features/breathwork`)
- **BreathworkSession**: Runtime state management
- Handles: running, paused, current phase, timers, real-time updates
- Used for: Active session control and UI state

### Core Layer (`/core`)
- **BreathworkSessionRecord**: Persistent data storage
- Handles: completed sessions, history, analytics, statistics
- Used for: Database persistence and historical analysis

## Structure

```
lib/core/
├── domain/
│   ├── entities/
│   │   └── breathwork_session_record.dart       # Domain entity
│   ├── repositories/
│   │   └── breathwork_session_record_repository.dart  # Repository interface
│   └── usecases/
│       ├── save_session_record.dart              # Save session use case
│       ├── get_user_session_records.dart         # Get records use case
│       └── get_user_statistics.dart              # Get stats use case
├── data/
│   ├── models/
│   │   └── breathwork_session_record_model.dart  # Data model with JSON
│   ├── datasources/
│   │   └── breathwork_session_record_remote_datasource.dart  # Supabase impl
│   └── repositories/
│       └── breathwork_session_record_repository_impl.dart  # Repository impl
└── providers/
    └── breathwork_session_record_providers.dart  # Riverpod providers
```

## Database Schema (Supabase)

Run this SQL in your Supabase SQL Editor:

```sql
CREATE TABLE breathwork_session_records (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  breathwork_ids TEXT[] NOT NULL,
  start_time TIMESTAMPTZ NOT NULL,
  end_time TIMESTAMPTZ NOT NULL,
  total_duration_ms INTEGER NOT NULL,
  actual_duration_ms INTEGER NOT NULL,
  total_breathworks INTEGER NOT NULL,
  completed_breathworks INTEGER NOT NULL,
  was_completed BOOLEAN NOT NULL DEFAULT false,
  metadata JSONB,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Indexes for better query performance
CREATE INDEX idx_session_records_user_id ON breathwork_session_records(user_id);
CREATE INDEX idx_session_records_start_time ON breathwork_session_records(start_time DESC);
CREATE INDEX idx_session_records_user_start ON breathwork_session_records(user_id, start_time DESC);

-- Row Level Security
ALTER TABLE breathwork_session_records ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own session records"
  ON breathwork_session_records FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own session records"
  ON breathwork_session_records FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own session records"
  ON breathwork_session_records FOR DELETE
  USING (auth.uid() = user_id);
```

## Usage Example

### Saving a Session Record

```dart
// In your breathwork feature, after session completes:
final sessionRecord = BreathworkSessionRecord(
  id: uuid.v4(),
  userId: currentUser.id,
  breathworkIds: session.breathworks.map((b) => b.id).toList(),
  startTime: session.startTime!,
  endTime: DateTime.now(),
  totalDuration: session.totalDuration,
  actualDuration: session.elapsedTime,
  totalBreathworks: session.breathworks.length,
  completedBreathworks: session.currentBreathworkIndex + 1,
  wasCompleted: session.isCompleted,
  metadata: {
    'notes': 'User notes here',
    'mood': 'relaxed',
  },
);

// Save using use case
final result = await ref.read(saveSessionRecordProvider).call(sessionRecord);

result.fold(
  (error) => print('Error: $error'),
  (record) => print('Saved: ${record.id}'),
);
```

### Getting User Session History

```dart
final result = await ref.read(getUserSessionRecordsProvider).call(
  userId,
  limit: 10,
  startDate: DateTime.now().subtract(Duration(days: 30)),
);

result.fold(
  (error) => print('Error: $error'),
  (records) {
    for (final record in records) {
      print('Session: ${record.durationInMinutes} min, ${record.completionPercentage}% complete');
    }
  },
);
```

### Getting User Statistics

```dart
final result = await ref.read(getUserStatisticsProvider).call(userId);

result.fold(
  (error) => print('Error: $error'),
  (stats) {
    print('Total sessions: ${stats.totalSessions}');
    print('Total time: ${stats.totalDuration.inMinutes} minutes');
    print('Current streak: ${stats.currentStreak} days');
    print('Longest streak: ${stats.longestStreak} days');
  },
);
```

## Key Features

✅ **Clean Architecture**: Proper separation of concerns  
✅ **Type Safety**: Full type safety with Either for error handling  
✅ **Testable**: Each layer can be tested independently  
✅ **Scalable**: Easy to add new use cases or swap data sources  
✅ **Database Agnostic**: Can swap Supabase for another backend  
✅ **Statistics**: Built-in streak calculation and analytics  
✅ **Security**: Row-level security policies in Supabase  

## Entity Properties

### BreathworkSessionRecord

- `id`: Unique identifier
- `userId`: User who completed the session
- `breathworkIds`: List of breathwork IDs in the session
- `startTime`: When the session started
- `endTime`: When the session ended
- `totalDuration`: Expected total duration
- `actualDuration`: Actual time spent (excluding pauses)
- `totalBreathworks`: Number of breathworks in session
- `completedBreathworks`: Number actually completed
- `wasCompleted`: Whether fully completed or stopped early
- `metadata`: Additional data (notes, mood, heart rate, etc.)

### Computed Properties

- `completionPercentage`: Percentage of breathworks completed
- `isPartiallyCompleted`: Whether some but not all completed
- `durationInMinutes`: Duration in minutes

### SessionStatistics

- `totalSessions`: Total number of sessions
- `completedSessions`: Number of fully completed sessions
- `totalDuration`: Total time spent across all sessions
- `averageCompletionRate`: Average completion percentage
- `currentStreak`: Days in a row with at least one session
- `longestStreak`: Longest streak ever achieved

## Integration with Breathwork Feature

When a breathwork session completes in the feature layer, convert it to a record:

```dart
// In your breathwork session controller
Future<void> _saveSessionRecord() async {
  final session = state.currentSession;
  if (session == null) return;

  final record = BreathworkSessionRecord(
    id: uuid.v4(),
    userId: currentUserId,
    breathworkIds: session.breathworks.map((b) => b.id).toList(),
    startTime: session.startTime!,
    endTime: DateTime.now(),
    totalDuration: session.totalDuration,
    actualDuration: session.elapsedTime,
    totalBreathworks: session.breathworks.length,
    completedBreathworks: session.currentBreathworkIndex + 1,
    wasCompleted: session.isCompleted,
  );

  await ref.read(saveSessionRecordProvider).call(record);
}
```
