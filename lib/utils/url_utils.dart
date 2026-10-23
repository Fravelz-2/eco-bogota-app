import 'package:url_launcher/url_launcher.dart';

Future<bool> openExternalUrl(String url) async {
  final uri = Uri.parse(url);
  if (await canLaunchUrl(uri)) {
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }
  return false;
}

Future<bool> openMaps(double lat, double lng, {String? label}) async {
  final name = label != null ? Uri.encodeComponent(label) : '';
  final url =
      'https://www.google.com/maps/search/?api=1&query=$lat,$lng${name.isNotEmpty ? '&query_place_id=$name' : ''}';
  return openExternalUrl(url);
}

Future<bool> openPhone(String phone) async {
  final digits = phone.replaceAll(RegExp(r'\D'), '');
  return openExternalUrl('tel:$digits');
}

Future<bool> openWhatsApp(String whatsapp) async {
  final digits = whatsapp.replaceAll(RegExp(r'\D'), '');
  return openExternalUrl('https://wa.me/$digits');
}
