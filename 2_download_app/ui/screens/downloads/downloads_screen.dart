import 'package:flutter/material.dart';
import 'package:w4/2_download_app/ui/providers/theme_color_provider.dart';
import 'package:w4/2_download_app/ui/screens/downloads/widgets/download_controler.dart';
import 'package:w4/2_download_app/ui/screens/downloads/widgets/download_tile.dart';
import 'package:w4/2_download_app/ui/theme/theme.dart';

class DownloadsScreen extends StatelessWidget {
  final List<Ressource> ressources = [
    Ressource(name: "image1.png", size: 120),
    Ressource(name: "image2.png", size: 500),
    Ressource(name: "image3.png", size: 12000),
  ];

  final List<DownloadController> controllers = [];

  DownloadsScreen({super.key}) {
    for (Ressource ressource in ressources) {
      controllers.add(DownloadController(ressource));
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeColorProvider,
      builder: (context, _) {
        final currentThemeColor = themeColorProvider.currentThemeColor;

        return Container(
          color: currentThemeColor.backgroundColor,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              Text(
                "Downloads",
                style: AppTextStyles.heading.copyWith(
                  color: currentThemeColor.color,
                ),
              ),
              const SizedBox(height: 50),

              // Example download tiles
              ...controllers.map(
                (controller) => DownloadTile(controller: controller),
              ),
            ],
          ),
        );
      },
    );
  }
}
