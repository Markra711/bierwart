import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

/// Kontakt des Betreibers, wie auf `bier-wart.web.app/datenschutz`.
const kontaktEmail = 'bierwart.app@gmail.com';

/// Nutzungsbedingungen im Web (NFA-13).
final nutzungsbedingungenUrl = Uri.parse(
  'https://bier-wart.web.app/nutzungsbedingungen',
);

/// Seite der App im Play Store (UI-10): erst die Play-Store-App, sonst der
/// Browser.
const _paket = 'io.github.markra711.bierwart';
final playStoreAppUrl = Uri.parse('market://details?id=$_paket');
final playStoreWebUrl = Uri.parse(
  'https://play.google.com/store/apps/details?id=$_paket',
);

/// Öffnet Webseiten und E-Mails außerhalb der App. Tests überschreiben den
/// Provider.
abstract interface class LinkOeffner {
  /// `false`, wenn kein Browser oder Mail-Programm den Link annimmt.
  Future<bool> oeffnen(Uri ziel);
}

class GeraeteLinkOeffner implements LinkOeffner {
  @override
  Future<bool> oeffnen(Uri ziel) async {
    try {
      return await launchUrl(ziel, mode: LaunchMode.externalApplication);
    } on Exception {
      return false;
    }
  }
}

final linkOeffnerProvider = Provider<LinkOeffner>(
  (ref) => GeraeteLinkOeffner(),
);
