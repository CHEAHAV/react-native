class ProfileContent {
  const ProfileContent({
    required this.info,
    required this.story,
    required this.study,
    required this.career,
    required this.certification,
  });

  final ProfileInfo? info;
  final List<ProfileStory> story;
  final List<ProfileTimeline> study;
  final List<ProfileTimeline> career;
  final List<ProfileCertification> certification;

  bool get isEmpty =>
      info == null &&
      story.isEmpty &&
      study.isEmpty &&
      career.isEmpty &&
      certification.isEmpty;
}

class ProfileInfo {
  const ProfileInfo({
    required this.name,
    required this.description,
    required this.image,
  });

  final String name;
  final String description;
  final String image;
}

class ProfileStory {
  const ProfileStory({required this.title, required this.description});

  final String title;
  final String description;
}

class ProfileTimeline {
  const ProfileTimeline({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.date,
  });

  final String title;
  final String subtitle;
  final String description;
  final String date;
}

class ProfileCertification {
  const ProfileCertification({
    required this.name,
    required this.title,
    required this.icon,
  });

  final String name;
  final String title;
  final String icon;
}
