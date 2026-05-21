import 'package:portfolio/core/api_client.dart';
import 'package:portfolio/core/api_config.dart';
import 'package:portfolio/features/skill/model/skill_content.dart';
import 'package:portfolio/features/skill/model/skill_item.dart';

class SkillRepository {
  SkillRepository({ApiClient? apiClient})
    : apiClient = apiClient ?? ApiClient();

  final ApiClient apiClient;

  Future<SkillContent> loadSkillContent() async {
    final [
      teachStack,
      skill,
      projects,
      story,
      certifications,
      infos,
    ] = await Future.wait([
      apiClient.getAllWebsiteList('/teach-stacks'),
      apiClient.getAllWebsiteList('/skills'),
      apiClient.getAllWebsiteList('/projects'),
      apiClient.getAllWebsiteList('/stories'),
      apiClient.getAllWebsiteList('/certifications'),
      apiClient.getAllWebsiteList('/infos'),
    ]);

    return SkillContent(
      teachStack: teachStack.map(_mapTeachStack).toList(),
      skill: skill.map(_mapSkill).toList(),
      project: projects.map(_mapProject).toList(),
      story: story.map(_mapStory).toList(),
      certification: certifications.map(_mapCertification).toList(),
      info: infos.map(_mapInfo).toList(),
    );
  }

  TeachStackContent _mapTeachStack(Map<String, dynamic> item) {
    return TeachStackContent(
      nameLeft: (item['name_left'] ?? '').toString(),
      imageLeft: _resolveImage(
        item,
        linkKeys: const ['image_left_link'],
        imageKeys: const ['image_left'],
      ),
      nameRight: (item['name_right'] ?? '').toString(),
      imageRight: _resolveImage(
        item,
        linkKeys: const ['image_right_link'],
        imageKeys: const ['image_right'],
      ),
    );
  }

  SkillItem _mapSkill(Map<String, dynamic> item) {
    return SkillItem(
      name: (item['name'] ?? '').toString(),
      score: _scoreValue(item['score']),
      description: (item['description'] ?? '').toString(),
    );
  }

  Map<String, dynamic> _mapProject(Map<String, dynamic> item) {
    return {
      'id': item['id'],
      'name': (item['name'] ?? '').toString(),
      'description': (item['description'] ?? '').toString(),
      'image': _resolveImage(item),
    };
  }

  Map<String, dynamic> _mapCertification(Map<String, dynamic> item) {
    return {
      'id': item['id'],
      'name': (item['name'] ?? '').toString(),
      'title': (item['title'] ?? '').toString(),
      'icon': _resolveImage(item),
    };
  }

  StoryContent _mapStory(Map<String, dynamic> item) {
    return StoryContent(
      title: (item['title'] ?? '').toString(),
      description: (item['description'] ?? '').toString(),
      iconName: (item['icon_name'] ?? item['iconname'] ?? '').toString(),
      iconImage: _resolveImage(
        item,
        linkKeys: const ['icon_link', 'image_link'],
        imageKeys: const ['icon', 'image'],
      ),
    );
  }

  InfoContent _mapInfo(Map<String, dynamic> item) {
    return InfoContent(
      name: (item['title'] ?? '').toString(),
      description: (item['description'] ?? '').toString(),
      image: _resolveImage(
        item,
        linkKeys: const ['icon_link', 'image_link'],
        imageKeys: const ['icon', 'image'],
      ),
    );
  }

  num _scoreValue(dynamic score) {
    final str = (score ?? '').toString();
    // Try int first — if it parses cleanly, keep it as int
    final asInt = int.tryParse(str);
    if (asInt != null) return asInt.clamp(0, 10);

    // Otherwise parse as double
    final asDouble = double.tryParse(str) ?? 0.0;
    return asDouble.clamp(0, 10);
  }

  String _resolveImage(
    Map<String, dynamic> item, {
    List<String> linkKeys = const ['image_link', 'icon_link'],
    List<String> imageKeys = const ['image', 'icon'],
  }) {
    for (final key in linkKeys) {
      final value = (item[key] ?? '').toString();
      if (value.isNotEmpty) return _toAbsoluteUrl(value);
    }

    for (final key in imageKeys) {
      final value = (item[key] ?? '').toString();
      if (value.isNotEmpty) return value;
    }

    return '';
  }

  String _toAbsoluteUrl(String path) {
    if (path.startsWith('http://') || path.startsWith('https://')) return path;
    if (path.startsWith('/')) {
      return Uri.parse(ApiConfig.baseUrl).resolve(path).toString();
    }
    return path;
  }
}
