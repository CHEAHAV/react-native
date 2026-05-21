import 'package:portfolio/features/skill/model/skill_item.dart';

class SkillContent {
  const SkillContent({
    required this.teachStack,
    required this.skill,
    required this.project,
    required this.story,
    required this.certification,
    required this.info,
  });

  final List<TeachStackContent> teachStack;
  final List<SkillItem> skill;
  final List<Map<String, dynamic>> project;
  final List<StoryContent> story;
  final List<Map<String, dynamic>> certification;
  final List<InfoContent> info;

  bool get isEmpty =>
      teachStack.isEmpty && skill.isEmpty && project.isEmpty && story.isEmpty;
}

class TeachStackContent {
  const TeachStackContent({
    required this.nameLeft,
    required this.imageLeft,
    required this.nameRight,
    required this.imageRight,
  });

  final String nameLeft;
  final String imageLeft;
  final String nameRight;
  final String imageRight;
}

class InfoContent {
  final String name;
  final String image;
  final String description;

  const InfoContent({
    required this.name,
    required this.description,
    required this.image,
  });
}

class StoryContent {
  const StoryContent({
    required this.title,
    required this.description,
    required this.iconName,
    required this.iconImage,
  });

  final String title;
  final String description;
  final String iconName;
  final String iconImage;
}
