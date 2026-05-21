// import 'package:portfolio/API/controller/certification_repository.dart';
// import 'package:portfolio/API/controller/info_repository.dart';
// import 'package:portfolio/API/controller/project_repository.dart';
// import 'package:portfolio/API/controller/skill_repository.dart' as api_skill;
// import 'package:portfolio/API/controller/story_repository.dart';
// import 'package:portfolio/API/core/api_client.dart';
// import 'package:portfolio/API/core/api_config.dart';
// import 'package:portfolio/API/model/teach_stack.dart';
// import 'package:portfolio/features/skill/model/skill_content.dart';

// class SkillRepository {
//   SkillRepository({ApiClient? apiClient})
//     : apiClient = apiClient ?? ApiClient();

//   final ApiClient apiClient;

//   Future<SkillContent> loadSkillContent() async {
//     final [
//       infos,
//       teachStacks,
//       skills,
//       projects,
//       certifications,
//       stories,
//     ] = await Future.wait([
//       apiClient.getWebsiteList('/infos'),
//       apiClient.getWebsiteList('/teach-stacks'),
//       apiClient.getWebsiteList('/skills'),
//       apiClient.getWebsiteList('/projects'),
//       apiClient.getWebsiteList('/certifications'),
//       apiClient.getWebsiteList('/stories'),
//     ]);

//     return SkillContent(
//       info: infos.isNotEmpty ? mapInfo(infos.first) : null,
//       teachStack: teachStacks.isNotEmpty
//           ? _mapTeachStack(teachStacks.first)
//           : null,
//       skill: skills.map(api_skill.mapSkill).toList(),
//       project: projects.map(mapProject).toList(),
//       certification: certifications.map(mapCertification).toList(),
//       story: stories.map(mapStory).toList(),
//     );
//   }

//   TeachStack _mapTeachStack(Map<String, dynamic> item) {
//     return TeachStack(
//       nameleft: (item['name_left'] ?? item['nameleft'] ?? '').toString(),
//       imageleft: _resolveTeachStackImage(
//         item,
//         linkKey: 'image_left_link',
//         imageKey: 'image_left',
//       ),
//       nameright: (item['name_right'] ?? item['nameright'] ?? '').toString(),
//       imageright: _resolveTeachStackImage(
//         item,
//         linkKey: 'image_right_link',
//         imageKey: 'image_right',
//       ),
//     );
//   }

//   String _resolveTeachStackImage(
//     Map<String, dynamic> item, {
//     required String linkKey,
//     required String imageKey,
//   }) {
//     final link = (item[linkKey] ?? '').toString();
//     if (link.isNotEmpty) return _toAbsoluteUrl(link);

//     return (item[imageKey] ?? '').toString();
//   }

//   String _toAbsoluteUrl(String path) {
//     if (path.startsWith('http://') || path.startsWith('https://')) return path;
//     if (path.startsWith('/')) {
//       return Uri.parse(ApiConfig.baseUrl).resolve(path).toString();
//     }
//     return path;
//   }
// }
