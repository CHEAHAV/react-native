import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/skill.dart';

Skill mapSkill(Map<String, dynamic> item) => Skill(
  id: ApiObject.resolveID(item),
  name: ApiObject.resolveName(item),
  score: ApiObject.resolveScore(item),
  description: ApiObject.resolveDescription(item),
);
