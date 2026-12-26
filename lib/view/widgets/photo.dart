import 'package:cause_explorer/view/theme/kindred_theme.dart';
import 'package:material_ui/material_ui.dart';

class KindredPhoto extends StatelessWidget {
  const KindredPhoto(
    this.url, {
    this.height = 150,
    this.width,
    this.radius = const BorderRadius.all(Radius.circular(12)),
    super.key,
  });

  final String url;
  final double? height;
  final double? width;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: radius,
    child: Image.network(
      url,
      height: height,
      width: width,
      fit: BoxFit.cover,
      loadingBuilder: (context, child, progress) => progress == null
          ? child
          : Container(
              height: height,
              width: width,
              color: surfaceLow,
              child: const Center(
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
      errorBuilder: (context, error, stackTrace) => Container(
        height: height,
        width: width,
        color: surfaceLow,
        child: const Icon(Icons.image_not_supported_outlined, color: muted),
      ),
    ),
  );
}
