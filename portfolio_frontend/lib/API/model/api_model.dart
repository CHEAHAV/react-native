import 'package:portfolio/API/model/career.dart';
import 'package:portfolio/API/model/contact_me.dart';
import 'package:portfolio/API/model/filter.dart';
import 'package:portfolio/API/model/info.dart';
import 'package:portfolio/API/model/my_core.dart';
import 'package:portfolio/API/model/project.dart';
import 'package:portfolio/API/model/skill.dart';
import 'package:portfolio/API/model/social.dart';
import 'package:portfolio/API/model/story.dart';
import 'package:portfolio/API/model/study.dart';
import 'package:portfolio/API/model/teach_stack.dart';
import 'package:portfolio/API/model/certification.dart';

class ApiModel {
  final List<Career> career;
  final List<Certification> certification;
  final List<ContactMe> contactme;
  final List<Filter> filter;
  final List<Info> info;
  final List<MyCore> mycore;
  final List<Project> project;
  final List<Skill> skill;
  final List<Social> social;
  final List<Story> story;
  final List<Study> study;
  final List<TeachStack> teachstack;

  const ApiModel({
    required this.career,
    required this.certification,
    required this.contactme,
    required this.filter,
    required this.info,
    required this.mycore,
    required this.project,
    required this.skill,
    required this.social,
    required this.story,
    required this.study,
    required this.teachstack,
  });

  bool get isEmpty {
    return career.isEmpty &&
        certification.isEmpty &&
        contactme.isEmpty &&
        filter.isEmpty &&
        info.isEmpty &&
        mycore.isEmpty &&
        project.isEmpty &&
        skill.isEmpty &&
        social.isEmpty &&
        story.isEmpty &&
        study.isEmpty &&
        teachstack.isEmpty;
  }
}
