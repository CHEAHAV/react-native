class ContactContent {
  const ContactContent({required this.direct, required this.social});

  final List<ContactDirect> direct;
  final List<ContactSocial> social;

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
