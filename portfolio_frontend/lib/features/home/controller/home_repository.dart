import 'package:portfolio/core/api_client.dart';
import 'package:portfolio/core/api_config.dart';
import 'package:portfolio/features/home/model/home_content.dart';

class HomeRepository {
  HomeRepository({ApiClient? apiClient}) : apiClient = apiClient ?? ApiClient();

  final ApiClient apiClient;

  static const _defaultButton = 'Connect & Discuss';

  Future<HomeContent> loadHomeContent() async {
    final [filters, infos, mycores, projects] = await Future.wait([
      apiClient.getWebsiteList('/filters'),
      apiClient.getWebsiteList('/infos'),
      apiClient.getWebsiteList('/my-cores'),
      apiClient.getWebsiteList('/projects'),
    ]);

    return HomeContent(
      filters: filters
          .map((item) => (item['name'] ?? '').toString())
          .where((name) => name.isNotEmpty)
          .toList(),
      info: infos.isNotEmpty
          ? _mapItem(infos.first, extraKeys: {'button': _defaultButton})
          : null,
      mycore: mycores.map(_mapItem).toList(),
      project: projects.map(_mapItem).toList(),
    );
  }

  Map<String, dynamic> _mapItem(
    Map<String, dynamic> item, {
    Map<String, dynamic> extraKeys = const {},
  }) {
    return {
      'id': item['id'],
      'name': (item['name'] ?? '').toString(),
      'description': (item['description'] ?? '').toString(),
      'image': _resolveImage(item),
      for (final entry in extraKeys.entries)
        entry.key: (item[entry.key] ?? entry.value).toString(),
    };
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
