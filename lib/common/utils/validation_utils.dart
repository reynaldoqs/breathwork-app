import 'package:luthor/luthor.dart';

/// Utility class for handling validation results from Luthor
class ValidationUtils {
  /// Extracts error messages from a SchemaValidationResult
  /// Returns a single string with all error messages
  /// Multiple errors are separated by newlines
  /// First letter is capitalized and square brackets are removed
  static String getErrorMessage(SchemaValidationResult result) {
    if (result.isValid) {
      return '';
    }
    
    if (result is SchemaValidationError) {
      final errors = result.errors.values.toList();
      if (errors.isEmpty) {
        return 'Validation failed';
      }
      
      // Format each error: remove brackets and capitalize first letter
      final formattedErrors = errors.map((error) {
        String cleanError = error.toString().replaceAll(RegExp(r'[\[\]]'), '');
        if (cleanError.isNotEmpty) {
          cleanError = cleanError[0].toUpperCase() + cleanError.substring(1);
        }
        return cleanError;
      }).toList();
      
      // Join multiple errors with newlines for multiline display
      return formattedErrors.join('\n');
    }
    
    return 'Validation failed';
  }
  
  /// Gets the first error message from a SchemaValidationResult
  /// Useful when you only want to display one error at a time
  static String getFirstErrorMessage(SchemaValidationResult result) {
    if (result.isValid) {
      return '';
    }
    
    if (result is SchemaValidationError) {
      final errors = result.errors.values.toList();
      if (errors.isNotEmpty) {
        return errors.first;
      }
    }
    
    return 'Validation failed';
  }
  
  /// Checks if a SchemaValidationResult has errors
  static bool hasErrors(SchemaValidationResult result) {
    return !result.isValid;
  }
  
  /// Gets all error messages as a list
  static List<String> getErrorMessages(SchemaValidationResult result) {
    if (result.isValid) {
      return [];
    }
    
    if (result is SchemaValidationError) {
      return result.errors.values.cast<String>().toList();
    }
    
    return ['Validation failed'];
  }
}
