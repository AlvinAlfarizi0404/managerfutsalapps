import 'package:url_launcher/url_launcher.dart';

Future<void> openWhatsApp(String phone, String name) async {
  final url = Uri.parse(
    'https://wa.me/$phone?text=Halo $name, ini dari pelatih futsal.',
  );

  if (!await launchUrl(
    url,
    mode: LaunchMode.externalApplication,
  )) {
    throw 'Tidak bisa membuka WhatsApp';
  }
}
