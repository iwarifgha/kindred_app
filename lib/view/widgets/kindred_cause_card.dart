import 'package:cause_explorer/model/kindred_cause.dart';
import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:cause_explorer/view/widgets/photo.dart';
import 'package:material_ui/material_ui.dart';

class KindredCauseCard extends StatelessWidget {
  const KindredCauseCard({
    required this.cause,
    required this.onTap,
    required this.onFavorite,
    super.key,
  });

  final KindredCause cause;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    color: Colors.white,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: BorderSide(color: line.withValues(alpha: 0.6)),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 16 / 9,
                child: KindredPhoto(
                  cause.image,
                  radius: BorderRadius.zero,
                ),
              ),
              Positioned(
                left: 12,
                top: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    cause.category,
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(color: forest),
                  ),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Material(
                  color: Colors.white,
                  shape: const CircleBorder(),
                  child: IconButton(
                    tooltip: cause.favorite
                        ? 'Remove from saved causes'
                        : 'Save cause',
                    onPressed: onFavorite,
                    icon: Icon(
                      cause.favorite ? Icons.favorite : Icons.favorite_border,
                      color: terracotta,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(cause.title, style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  cause.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: (cause.progress / 100).clamp(0.0, 1.0),
                    minHeight: 8,
                    backgroundColor: const Color(0xFFE3EAE5),
                    color: forest,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Text(
                      formatUsd(parseUsd(cause.raised)),
                      style: Theme.of(
                        context,
                      ).textTheme.labelMedium?.copyWith(color: ink),
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        'of ${formatUsd(parseUsd(cause.goal))}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    Text(
                      '${cause.progress}% funded',
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(color: forest),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
