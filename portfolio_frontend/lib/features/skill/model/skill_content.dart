import 'package:portfolio/features/skill/model/skill_item.dart';

class SkillContent {
  const SkillContent({
    required this.teachStack,
    required this.skill,
    required this.story,
  });

  final List<TeachStackContent> teachStack;
  final List<SkillItem> skill;
  final List<StoryContent> story;

  bool get isEmpty => teachStack.isEmpty && skill.isEmpty && story.isEmpty;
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
