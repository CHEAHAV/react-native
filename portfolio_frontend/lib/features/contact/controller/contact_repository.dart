import 'package:portfolio/core/api_client.dart';
import 'package:portfolio/core/api_config.dart';
import 'package:portfolio/features/contact/model/contact_content.dart';

class ContactRepository {
  ContactRepository({ApiClient? apiClient})
    : apiClient = apiClient ?? ApiClient();

  final ApiClient apiClient;

  Future<ContactContent> loadContactContent() async {
    final [direct, social, info] = await Future.wait([
      apiClient.getWebsiteList('/contacts'),
      apiClient.getWebsiteList('/socials'),
      apiClient.getAllWebsiteList('/infos'),
    ]);

    return ContactContent(
      direct: direct.map(_mapDirect).toList(),
      social: social.map(_mapSocial).toList(),
      info: info.map(_mapInfo).toList(),
    );
  }

  ContactDirect _mapDirect(Map<String, dynamic> item) {
    return ContactDirect(
      name: (item['name'] ?? '').toString(),
      description: (item['description'] ?? '').toString().trim(),
      icon: _resolveImage(item),
    );
  }

  ContactSocial _mapSocial(Map<String, dynamic> item) {
    return ContactSocial(
      name: (item['name'] ?? '').toString(),
      icon: _resolveImage(item),
    );
  }

  Info _mapInfo(Map<String, dynamic> item) {
    return Info(image: _resolveImage(item));
  }

  String _resolveImage(Map<String, dynamic> item) {
    final link = (item['image_link'] ?? item['icon_link'] ?? '').toString();
    if (link.isNotEmpty) return _toAbsoluteUrl(link);

    return (item['image'] ?? item['icon'] ?? '').toString();
  }

  String _toAbsoluteUrl(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    if (path.startsWith('/')) {
      return Uri.parse(ApiConfig.baseUrl).resolve(path).toString();
    }
    return path;
  }
}
