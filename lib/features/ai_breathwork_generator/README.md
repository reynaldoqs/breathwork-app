# AI Breathwork Generator Feature

This feature provides AI-powered breathwork exercise generation using OpenAI's GPT models.

## Architecture

Follows clean architecture pattern with three layers:

### Domain Layer
- **Entity**: `BreathworkGenerationRequest` - Request parameters for generation
- **Repository Interface**: `AiBreathworkRepository` - Contract for AI generation
- **Use Case**: `GenerateBreathwork` - Business logic for generation

### Data Layer
- **Data Source**: `OpenAiBreathworkDataSource` - OpenAI API integration
- **Repository Implementation**: `AiBreathworkRepositoryImpl` - Repository implementation

### Presentation Layer
- **Providers**: Riverpod providers for dependency injection
- **State**: `AiBreathworkGeneratorState` - UI state management
- **Notifier**: `AiBreathworkGenerator` - State management logic

## Setup

### 1. Install Dependencies
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
```

### 2. Configure OpenAI API Key
Set your OpenAI API key before using the feature:

```dart
import 'package:dart_openai/dart_openai.dart';

// In your app initialization (e.g., main.dart)
OpenAI.apiKey = 'your-api-key-here';
```

**Security Note**: Never hardcode API keys. Use environment variables or secure storage:
- For development: Use `--dart-define` or `.env` files
- For production: Use Flutter's secure storage or backend proxy

## Usage

### Basic Example

```dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/domain/entities/breathwork_generation_request.dart';
import 'package:ai_breathing_app/features/ai_breathwork_generator/presentation/providers/ai_breathwork_generator_provider.dart';

class MyWidget extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final generatorState = ref.watch(aiBreathworkGeneratorProvider);
    final generator = ref.read(aiBreathworkGeneratorProvider.notifier);

    return Column(
      children: [
        if (generatorState.isLoading)
          CircularProgressIndicator(),
        
        if (generatorState.error != null)
          Text('Error: ${generatorState.error}'),
        
        if (generatorState.generatedBreathwork != null)
          Text('Generated: ${generatorState.generatedBreathwork!.name}'),
        
        ElevatedButton(
          onPressed: () {
            final request = BreathworkGenerationRequest(
              prompt: 'Create a relaxing breathing exercise',
              targetDuration: '5 minutes',
              difficulty: 'beginner',
              goal: 'relaxation',
            );
            generator.generateBreathwork(request);
          },
          child: Text('Generate Breathwork'),
        ),
      ],
    );
  }
}
```

### Request Parameters

- **prompt** (required): Main description of desired breathwork
- **targetDuration** (optional): Target duration (e.g., "5 minutes", "10 minutes")
- **difficulty** (optional): Difficulty level ("beginner", "intermediate", "advanced")
- **goal** (optional): Purpose ("relaxation", "focus", "energy")

### Example Requests

```dart
// Simple relaxation exercise
final request1 = BreathworkGenerationRequest(
  prompt: 'Create a calming breathing exercise for stress relief',
);

// Specific parameters
final request2 = BreathworkGenerationRequest(
  prompt: 'Box breathing for focus',
  targetDuration: '5 minutes',
  difficulty: 'beginner',
  goal: 'focus',
);

// Advanced exercise
final request3 = BreathworkGenerationRequest(
  prompt: 'Energizing breath work for morning routine',
  difficulty: 'advanced',
  goal: 'energy',
);
```

## AI Prompt Engineering

The data source uses a carefully crafted system prompt that:
- Enforces breathwork validation rules (must start with inhale, end with exhale)
- Ensures safe duration ranges (2-10 seconds per phase)
- Returns structured JSON responses
- Provides context about breathwork types

## Validation

Generated breathwork exercises are validated using `Breathwork.validated()` factory constructor, which ensures:
1. First phase is always "inhale"
2. Last phase is always "exhale"
3. After "inhale" comes "hold" or "exhale"
4. Phases are not empty

## Error Handling

Errors are handled at multiple levels:
- **API Errors**: Network issues, invalid API key, rate limits
- **Validation Errors**: Invalid breathwork structure from AI
- **Parsing Errors**: Malformed JSON responses

All errors are returned as `Either<String, Breathwork>` using fpdart.

## Future Enhancements

- [ ] Add caching for generated exercises
- [ ] Support for multiple AI providers (Anthropic, etc.)
- [ ] User feedback loop for improving generations
- [ ] Save/favorite generated exercises
- [ ] Share generated exercises with community
