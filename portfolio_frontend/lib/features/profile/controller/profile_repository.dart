import 'package:portfolio/API/core/api_client.dart';
import 'package:portfolio/API/core/api_config.dart';
import 'package:portfolio/features/profile/model/profile_content.dart';

class ProfileRepository {
  ProfileRepository({ApiClient? apiClient})
    : apiClient = apiClient ?? ApiClient();

  final ApiClient apiClient;

  Future<ProfileContent> loadProfileContent() async {
    final [infos, story, study, career, certification] = await Future.wait([
      apiClient.getWebsiteList('/infos'),
      apiClient.getWebsiteList('/stories'),
      apiClient.getWebsiteList('/studies'),
      apiClient.getWebsiteList('/careers'),
      apiClient.getWebsiteList('/certifications'),
    ]);

    return ProfileContent(
      info: infos.isNotEmpty ? _mapInfo(infos.first) : null,
      story: story.map(_mapStory).toList(),
      study: study.map(_mapTimeline).toList(),
      career: career.map(_mapTimeline).toList(),
      certification: certification.map(_mapCertification).toList(),
    );
  }

  ProfileInfo _mapInfo(Map<String, dynamic> item) {
    return ProfileInfo(
      name: (item['name'] ?? '').toString(),
      description: (item['description'] ?? '').toString(),
      image: _resolveImage(item),
    );
  }

  ProfileStory _mapStory(Map<String, dynamic> item) {
    return ProfileStory(
      title: (item['title'] ?? '').toString(),
      description: (item['description'] ?? '').toString(),
    );
  }

  ProfileTimeline _mapTimeline(Map<String, dynamic> item) {
    return ProfileTimeline(
      title: (item['title'] ?? '').toString(),
      subtitle: (item['sub_title'] ?? item['subtitle'] ?? '').toString(),
      description: (item['description'] ?? '').toString(),
      date: (item['date'] ?? '').toString(),
    );
  }

  ProfileCertification _mapCertification(Map<String, dynamic> item) {
    return ProfileCertification(
      name: (item['name'] ?? '').toString(),
      title: (item['title'] ?? '').toString(),
      icon: _resolveImage(item),
    );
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
