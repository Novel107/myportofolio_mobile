import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailPage extends StatelessWidget {
  const ExperienceDetailPage({required this.experience, super.key});

  final Experience experience;

  @override
  Widget build(BuildContext context) {
    final categoryText = experience.categoryDisplay.isNotEmpty
        ? experience.categoryDisplay
        : experience.category;

    return Scaffold(
      appBar: AppBar(
        title: Text(experience.title),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  experience.title,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Chip(
                      label: Text(categoryText),
                      backgroundColor: Colors.indigo.shade50,
                    ),
                    Chip(
                      avatar: Icon(
                        experience.isOngoing
                            ? Icons.timelapse
                            : Icons.check_circle_outline,
                        size: 18,
                        color: experience.isOngoing
                            ? Colors.orange.shade800
                            : Colors.green.shade700,
                      ),
                      label: Text(
                        experience.isOngoing ? 'Sedang Berlangsung' : 'Selesai',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.star, size: 20, color: Colors.amber),
                    const SizedBox(width: 6),
                    Text(
                      '${experience.starCount} bintang',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 24),
                const Text(
                  'Deskripsi',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  experience.description,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
