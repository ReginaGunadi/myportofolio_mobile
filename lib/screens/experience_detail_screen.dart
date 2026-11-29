import 'package:material_ui/material_ui.dart';
import 'package:myportofolio_mobile/models/experience.dart';

class ExperienceDetailScreen extends StatelessWidget {
  const ExperienceDetailScreen({super.key, required this.experience});

  final Experience experience;

  String toRawGithubUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return url;

    if (uri.host == 'github.com' &&
        uri.pathSegments.length >= 5 &&
        uri.pathSegments[2] == 'blob') {
      final owner = uri.pathSegments[0];
      final repo = uri.pathSegments[1];
      final branch = uri.pathSegments[3];
      final filePath = uri.pathSegments.sublist(4).join('/');
      return 'https://raw.githubusercontent.com/$owner/$repo/$branch/$filePath';
    }

    return url;
  }

  String _formatDateOrDash(DateTime? date) {
    if (date == null) return '-';
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString();
    return '$day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(experience.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kategori: ${experience.category}'),
            const SizedBox(height: 8),
            Text(experience.description),
            const SizedBox(height: 8),
            Text('Mulai: ${_formatDateOrDash(experience.startedAt)}'),
            Text('Selesai: ${_formatDateOrDash(experience.endedAt)}'),
            const SizedBox(height: 8),
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.network(
                toRawGithubUrl(experience.thumbnail),
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.broken_image);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
