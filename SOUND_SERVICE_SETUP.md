# Breathwork Sound Service Implementation

## Overview
A complete clean architecture implementation for playing breathing sounds ("inhale", "exhale", "hold") during breathwork sessions.

## Architecture

### Domain Layer
- **Entities**: `BreathSound`, `SoundConfig`, `VoiceType`
- **Repository Interface**: `SoundRepository`
- **Use Cases**: 
  - `PlayBreathSound` - Plays a breathing instruction sound
  - `UpdateSoundConfig` - Updates sound configuration (volume, voice type, enabled)

### Data Layer
- **Data Source**: `SoundLocalDataSource` - Manages audio playback using audioplayers package
- **Repository Implementation**: `SoundRepositoryImpl` - Implements domain repository

### Presentation Layer
- **Providers**: Riverpod providers for dependency injection
- **Sound Phase Listener**: Automatically plays sounds when breathing phases change
- **Settings Integration**: UI for controlling sound settings

## Setup Steps

### 1. Add Dependencies

Add to `pubspec.yaml`:

```yaml
dependencies:
  audioplayers: ^6.0.0  # Or latest version
```

Run:
```bash
flutter pub get
```

### 2. Generate Riverpod Code

Run the code generator:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Create Sound Assets

Create the following directory structure:
```
assets/
  sounds/
    female/
      inhale.mp3
      exhale.mp3
      hold.mp3
    male/
      inhale.mp3
      exhale.mp3
      hold.mp3
```

### 4. Update pubspec.yaml Assets

Add to `pubspec.yaml`:
```yaml
flutter:
  assets:
    - assets/sounds/female/
    - assets/sounds/male/
```

### 5. Initialize Sound Listener

In your breathwork screen, add the sound phase listener:

```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  // Initialize sound phase listener
  ref.watch(soundPhaseListenerProvider);
  
  // Rest of your widget code...
}
```

## Usage

### Playing Sounds Manually
```dart
final soundPlayer = ref.read(soundPlayerProvider.notifier);
await soundPlayer.play(BreathSound.inhale);
```

### Updating Sound Configuration
```dart
final soundConfig = ref.read(soundConfigNotifierProvider.notifier);

// Enable/disable sound
await soundConfig.setEnabled(true);

// Change volume (0.0 to 1.0)
await soundConfig.setVolume(0.8);

// Change voice type
await soundConfig.setVoiceType(VoiceType.male);
```

### Accessing Current Configuration
```dart
final config = ref.watch(soundConfigNotifierProvider);
print('Volume: ${config.volume}');
print('Enabled: ${config.isEnabled}');
print('Voice: ${config.voiceType}');
```

## File Structure

```
lib/features/breathwork/
├── domain/
│   ├── entities/
│   │   └── breath_sound.dart
│   ├── repositories/
│   │   └── sound_repository.dart
│   └── usecases/
│       ├── play_breath_sound.dart
│       └── update_sound_config.dart
├── data/
│   ├── datasources/
│   │   └── sound_local_data_source.dart
│   └── repositories/
│       └── sound_repository_impl.dart
└── presentation/
    ├── providers/
    │   ├── sound_service.dart
    │   └── sound_phase_listener.dart
    └── widgets/
        └── breathwork_settings.dart (updated)
```

## How It Works

1. **Automatic Sound Playback**: The `SoundPhaseListener` watches the breathwork session state
2. **Phase Detection**: When a phase changes (inhale → hold → exhale), it triggers the appropriate sound
3. **Configuration**: Users can control volume, voice type, and enable/disable sounds via settings
4. **Clean Architecture**: All business logic is in the domain layer, data access in data layer, UI in presentation

## Next Steps

1. **Add audioplayers dependency** to pubspec.yaml
2. **Run build_runner** to generate Riverpod code
3. **Create sound assets** (MP3 files for each instruction)
4. **Add sound listener** to breathwork screen
5. **Test** the implementation

## Recording Sound Files

You can:
- Record your own voice instructions
- Use text-to-speech services (Google Cloud TTS, Amazon Polly)
- Hire voice actors on Fiverr/Upwork
- Use AI voice generation tools

Each file should be short (1-2 seconds) and clearly say:
- "Inhale" or "Breathe in"
- "Exhale" or "Breathe out"  
- "Hold"

## Troubleshooting

**Sounds not playing?**
- Check that assets are properly declared in pubspec.yaml
- Verify sound files exist in the correct directories
- Ensure sound is enabled in settings
- Check volume is not set to 0

**Build errors?**
- Run `dart run build_runner build --delete-conflicting-outputs`
- Ensure all imports are correct
- Check that audioplayers package is installed
