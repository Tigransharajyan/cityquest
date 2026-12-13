import 'package:material_ui/material_ui.dart';

import '../../../core/app_navigator.dart';
import '../../../core/link_launcher.dart';
import '../../../core/strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/category_style.dart';
import '../../../models/place.dart';
import '../../../models/place_photo.dart';
import '../../../models/quest.dart';

/// Titled block of the details screen ("Վայրի մասին", "Հետաքրքիր փաստեր"…).
class DetailsSection extends StatelessWidget {
  /// Creates the section.
  ///
  /// @param title section heading
  /// @param child section content
  const DetailsSection({super.key, required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

/// Three key facts side by side: year, opening hours and entry fee.
class InfoStrip extends StatelessWidget {
  /// Creates the strip.
  ///
  /// @param place place whose facts are shown
  const InfoStrip({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 6),
      decoration: BoxDecoration(
        color: AppColors.mist,
        borderRadius: BorderRadius.circular(20),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            _InfoItem(
              icon: Icons.history_edu_rounded,
              label: AppStrings.yearBuilt,
              value: place.yearBuilt,
            ),
            const VerticalDivider(indent: 4, endIndent: 4),
            _InfoItem(
              icon: Icons.schedule_rounded,
              label: AppStrings.openingHours,
              value: place.openingHours,
            ),
            const VerticalDivider(indent: 4, endIndent: 4),
            _InfoItem(
              icon: Icons.confirmation_number_outlined,
              label: AppStrings.entryFee,
              value: place.entryFee,
            ),
          ],
        ),
      ),
    );
  }
}

/// One column of [InfoStrip].
class _InfoItem extends StatelessWidget {
  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Column(
          children: [
            Icon(icon, color: AppColors.apricot, size: 22),
            const SizedBox(height: 6),
            Text(label, style: textTheme.bodySmall),
            const SizedBox(height: 2),
            Text(
              value,
              textAlign: TextAlign.center,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: textTheme.labelLarge?.copyWith(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

/// Address with an "Open in maps" button.
class AddressCard extends StatelessWidget {
  /// Creates the card.
  ///
  /// @param place place whose address is shown
  const AddressCard({super.key, required this.place});

  final Place place;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: AppColors.apricotSoft,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.place_rounded,
                  color: AppColors.apricot,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(AppStrings.address, style: textTheme.bodySmall),
                    const SizedBox(height: 2),
                    Text(place.address, style: textTheme.titleMedium),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => LinkLauncher.openOrNotify(
                context,
                LinkLauncher.mapsUri(place),
              ),
              icon: const Icon(Icons.map_outlined),
              label: const Text(AppStrings.openInMaps),
            ),
          ),
        ],
      ),
    );
  }
}

/// List of short interesting facts, each with an apricot spark icon.
class FactsList extends StatelessWidget {
  /// Creates the list.
  ///
  /// @param facts fact sentences to show
  const FactsList({super.key, required this.facts});

  final List<String> facts;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final fact in facts)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.apricotSoft,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: AppColors.apricot,
                    size: 16,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    fact,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Compact link to a quest that passes through this place.
class RelatedQuestTile extends StatelessWidget {
  /// Creates the tile.
  ///
  /// @param quest quest to link to
  const RelatedQuestTile({super.key, required this.quest});

  final Quest quest;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Material(
      color: AppColors.mist,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => AppNavigator.openQuest(context, quest.id),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Icon(Icons.flag_rounded, color: quest.difficulty.color),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(quest.title, style: textTheme.titleMedium),
                    const SizedBox(height: 2),
                    Text(
                      '${AppStrings.stopsCount(quest.steps.length)} · '
                      '${AppStrings.points(quest.points)}',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: AppColors.inkSoft),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Photo: author · license" line that opens the original on Commons.
class PhotoCredit extends StatelessWidget {
  /// Creates the credit line.
  ///
  /// @param photo photo whose author is credited
  const PhotoCredit({super.key, required this.photo});

  final PlacePhoto photo;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () =>
          LinkLauncher.openOrNotify(context, Uri.parse(photo.sourceUrl)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          children: [
            const Icon(
              Icons.photo_camera_outlined,
              size: 16,
              color: AppColors.inkFaint,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                '${AppStrings.photoBy} ${photo.author} · ${photo.license}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
            const Icon(
              Icons.open_in_new_rounded,
              size: 16,
              color: AppColors.inkFaint,
            ),
          ],
        ),
      ),
    );
  }
}
