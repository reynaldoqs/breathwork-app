import 'package:flutter/material.dart';
import 'app_tag.dart';

/// Example widget demonstrating all tag variants
/// 
/// This is a reference file showing how to use the AppTag widget.
/// You can delete this file if not needed.
class AppTagExample extends StatelessWidget {
  const AppTagExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tag Examples'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Premium tag (gold)
            AppTag(
              label: 'PREMIUM',
              variant: AppTagVariant.premium,
            ),
            const SizedBox(height: 16),
            
            // New tag (green)
            AppTag(
              label: 'NEW',
              variant: AppTagVariant.new_,
            ),
            const SizedBox(height: 16),
            
            // Popular tag (red)
            AppTag(
              label: 'POPULAR',
              variant: AppTagVariant.popular,
            ),
            const SizedBox(height: 16),
            
            // Featured tag (purple)
            AppTag(
              label: 'FEATURED',
              variant: AppTagVariant.featured,
            ),
            const SizedBox(height: 32),
            
            // Example with custom labels
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                AppTag(label: 'PRO', variant: AppTagVariant.premium),
                AppTag(label: 'NEW', variant: AppTagVariant.new_),
                AppTag(label: 'HOT', variant: AppTagVariant.popular),
                AppTag(label: 'BETA', variant: AppTagVariant.featured),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
