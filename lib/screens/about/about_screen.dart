import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../core/link_launcher.dart';
import '../../core/strings.dart';
import '../../core/theme/app_colors.dart';
import '../../state/catalog_controller.dart';
import '../../widgets/place_image.dart';

/// A library or tool used by the project, shown in the "about" screen.
class _Technology {
  const _Technology(this.name, this.purpose, this.license);

  final String name;
  final String purpose;
  final String license;
}

/// Information about the app: goal, technologies, and credits for every
/// photo, font and text source (required by their licenses).
class AboutScreen extends StatelessWidget {
  /// Creates the screen.
  const AboutScreen({super.key});

  /// Version shown under the app name; keep in sync with `pubspec.yaml`.
  static const _version = '1.0.0';

  static const _fontLicenseUrl = 'https://openfontlicense.org';

  static const _technologies = [
    _Technology(
      'Flutter · Dart',
      'UI և հավելվածի տրամաբանություն',
      'BSD-3-Clause',
    ),
    _Technology('material_ui', 'Material Design բաղադրիչներ', 'BSD-3-Clause'),
    _Technology('provider', 'Վիճակի կառավարում', 'MIT'),
    _Technology(
      'shared_preferences',
      'Ընտրյալների և միավորների պահպանում',
      'BSD-3-Clause',
    ),
    _Technology('url_launcher', 'Քարտեզի և հղումների բացում', 'BSD-3-Clause'),
  ];

  @override
  Widget build(BuildContext context) {
    final places = context.watch<CatalogController>().places;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.aboutApp)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          20,
          8,
          20,
          MediaQuery.paddingOf(context).bottom + 32,
        ),
        children: [
          const _AppBadge(version: _version),
          const SizedBox(height: 16),
          Text(AppStrings.aboutText, style: textTheme.bodyLarge),
          _Section(
            title: AppStrings.technologies,
            children: [
              for (final tech in _technologies)
                _CreditRow(
                  title: tech.name,
                  subtitle: '${tech.purpose} · ${tech.license}',
                ),
            ],
          ),
          _Section(
            title: AppStrings.photoCredits,
            children: [
              for (final place in places)
                if (place.coverPhoto case final photo?)
                  _CreditRow(
                    leading: PlaceImage(
                      place: place,
                      cacheWidth: 120,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    title: place.name,
                    subtitle:
                        '${photo.author} · ${photo.license} · '
                        'Wikimedia Commons',
                    onTap: () => LinkLauncher.openOrNotify(
                      context,
                      Uri.parse(photo.sourceUrl),
                    ),
                  ),
            ],
          ),
          _Section(
            title: AppStrings.fontCredits,
            children: [
              _CreditRow(
                title: 'Noto Sans Armenian, Noto Sans',
                subtitle:
                    '© The Noto Project Authors · SIL Open Font License 1.1',
                onTap: () => LinkLauncher.openOrNotify(
                  context,
                  Uri.parse(_fontLicenseUrl),
                ),
              ),
            ],
          ),
          _Section(
            title: AppStrings.textSources,
            children: [
              Text(AppStrings.textSourcesText, style: textTheme.bodyMedium),
            ],
          ),
          const SizedBox(height: 32),
          Center(
            child: Text(
              AppStrings.teamCredit,
              textAlign: TextAlign.center,
              style: textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}

/// App icon, name and version.
class _AppBadge extends StatelessWidget {
  const _AppBadge({required this.version});

  final String version;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: AppColors.ink,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.explore_rounded,
            color: AppColors.apricot,
            size: 36,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppStrings.appName, style: textTheme.headlineMedium),
            Text(version, style: textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}

/// Titled group of rows.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

/// One credit line with optional thumbnail and link.
class _CreditRow extends StatelessWidget {
  const _CreditRow({
    required this.title,
    required this.subtitle,
    this.leading,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final Widget? leading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            if (leading != null) ...[
              SizedBox.square(dimension: 44, child: leading),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(subtitle, style: textTheme.bodySmall),
                ],
              ),
            ),
            if (onTap != null)
              const Icon(
                Icons.open_in_new_rounded,
                size: 18,
                color: AppColors.inkFaint,
              ),
          ],
        ),
      ),
    );
  }
}
