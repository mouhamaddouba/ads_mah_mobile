import 'package:url_launcher/url_launcher.dart';

abstract class AppLauncherUtils {
  static Future<void> launchInBrowser(
    String url,
  ) async {
    if (url.isEmpty) {
      return;
    }

    final uri = Uri.parse(
      url,
    );

    final result = !await canLaunchUrl(
      uri,
    );

    if (!result) {
      throw 'Could not launch $url';
    }

    await launchUrl(
      uri,
    );
  }

  static Future<void> launchEmail(
    String email,
  ) async {
    if (email.isEmpty) {
      return;
    }

    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
    );

    await launchUrl(
      emailLaunchUri,
    );
  }

  static Future<void> launchPhone(
    String phoneNumber,
  ) async {
    if (phoneNumber.isEmpty) {
      return;
    }

    final Uri params = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );

    final result = await canLaunchUrl(
      Uri.parse(
        params.toString(),
      ),
    );

    if (!result) {
      throw 'Could not launch phone';
    }

    await launchUrl(
      Uri.parse(
        params.toString(),
      ),
    );
  }

  static Future<void> launchMap({
    double zoomLevel = 15.0,
    required double latitude,
    required double longitude,
  }) async {
    final url = _buildGoogleMapsUrl(
      latitude,
      longitude,
      zoomLevel: zoomLevel,
    );

    final uri = Uri.parse(
      url,
    );

    final result = await launchUrl(
      uri,
    );

    if (!result) {
      throw 'Could not launch Google Maps';
    }
  }

  static String _buildGoogleMapsUrl(
    double latitude,
    double longitude, {
    double zoomLevel = 15.0,
  }) {
    final params = {
      'q': 'loc:$latitude,$longitude',
      'z': zoomLevel.toString(),
    };

    final queryParameters = _encodeQueryParameters(
      params,
    );

    final url = 'https://www.google.com/maps?$queryParameters';

    return url;
  }

  static String _encodeQueryParameters(
    Map<String, String> params,
  ) {
    return params.entries.map(
      (
        MapEntry<String, String> param,
      ) {
        final key = Uri.encodeComponent(
          param.key,
        );

        final value = Uri.encodeComponent(
          param.value,
        );
        return '$key=$value';
      },
    ).join(
      '&',
    );
  }
}
