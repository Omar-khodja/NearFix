import 'dart:io';

import 'package:fixnear/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class ShopPhotosWidget extends StatelessWidget {
  const ShopPhotosWidget({super.key, this.images, this.imagefile});

  final List<String>? images;
  final List<File>? imagefile;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return  Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.shopPhotos, style: theme.textTheme.titleMedium),
          const SizedBox(height: 12),
          if (imagefile != null && imagefile!.isNotEmpty)
            SizedBox(
              height: 200,
              child: CarouselView.weighted(
                flexWeights: imagefile!.length == 1 ? const [1] : const [5, 2],
                itemSnapping: true,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onTap: (index) => _openViewerFile(context, index),
                children: [
                  for (final url in imagefile!)
                    Image.file(
                      url,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.broken_image_outlined),
                    ),
                ],
              ),
            ),
          if (images != null && images!.isNotEmpty)
            SizedBox(
              height: 200,
              child: CarouselView.weighted(
                flexWeights: images!.length == 1 ? const [1] : const [5, 2],
                itemSnapping: true,
                padding: const EdgeInsets.symmetric(horizontal: 4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                onTap: (index) => _openViewer(context, index),
                children: [
                  for (final url in images!)
                    Image.network(
                      url,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const Icon(Icons.broken_image_outlined),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  void _openViewer(BuildContext context, int initialIndex) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
          body: PageView.builder(
            controller: PageController(initialPage: initialIndex),
            itemCount: images!.length,
            itemBuilder: (_, index) => InteractiveViewer(
              child: Center(child: Image.network(images![index])),
            ),
          ),
        ),
      ),
    );
  }

  void _openViewerFile(BuildContext context, int initialIndex) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
          ),
          body: PageView.builder(
            controller: PageController(initialPage: initialIndex),
            itemCount: imagefile!.length,
            itemBuilder: (_, index) => InteractiveViewer(
              child: Center(child: Image.file(imagefile![index])),
            ),
          ),
        ),
      ),
    );
  }
}
