class ContactContent {
  const ContactContent({
    required this.direct,
    required this.social,
    required this.info,
  });

  final List<ContactDirect> direct;
  final List<ContactSocial> social;
  final List<Info> info;

  bool get isEmpty => direct.isEmpty && social.isEmpty;
}

class ContactDirect {
  const ContactDirect({
    required this.name,
    required this.description,
    required this.icon,
  });

  final String name;
  final String description;
  final String icon;
}

class ContactSocial {
  const ContactSocial({required this.name, required this.icon});

  final String name;
  final String icon;
}

class Info {
  const Info({required this.image});

  final String image;
}
