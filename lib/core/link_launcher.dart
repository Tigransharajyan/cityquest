import 'dart:developer' as developer;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/place.dart';
import 'strings.dart';

/// Opens external links: maps for a place, photo sources and so on.
abstract final class LinkLauncher {
  /// Builds a universal Google Maps link that works in a browser and in the
  /// Maps app on Android and iOS.
  ///
  /// @param place place to show on the map
  /// @return link to the place's coordinates
  static Uri mapsUri(Place place) => Uri.https(
    'www.google.com',
    '/maps/search/',
    {'api': '1', 'query': '${place.latitude},${place.longitude}'},
  );

  /// Opens a link in an external app (browser, maps).
  ///
  /// @param uri link to open
  /// @return `true` if the system opened the link, `false` otherwise
  static Future<bool> open(Uri uri) async {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on PlatformException catch (error, stackTrace) {
      developer.log(
        'Could not open $uri',
        name: 'LinkLauncher',
        error: error,
        stackTrace: stackTrace,
      );
      return false;
    }
  }

  /// Opens a link and shows a short error message if that is impossible
  /// (for example, no browser is installed).
  ///
  /// @param context build context used to show the message
  /// @param uri link to open
  static Future<void> openOrNotify(BuildContext context, Uri uri) async {
    final messenger = ScaffoldMessenger.maybeOf(context);
    final opened = await open(uri);
    if (opened || messenger == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(AppStrings.linkError)));
  }
}
