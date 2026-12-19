import 'package:url_launcher/url_launcher.dart';

class PhoneService {
  const PhoneService();

  Future<void> callNumber(String number) async {
    final Uri uri = Uri(scheme: 'tel', path: number);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}
