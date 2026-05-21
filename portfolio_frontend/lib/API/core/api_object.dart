class ApiObject {
  static String resolveID(Map<String, dynamic> item) {
    return (item['id'] ?? item['ID'] ?? '').toString();
  }

  static String resolveName(Map<String, dynamic> item) {
    return (item['name'] ??
            item['Name'] ??
            item['nameleft'] ??
            item['name_left'] ??
            item['nameright'] ??
            item['name_right'] ??
            '')
        .toString();
  }

  static String resolveTitle(Map<String, dynamic> item) {
    return (item['title'] ?? item['Title'] ?? '').toString();
  }

  static String resolveSubTitle(Map<String, dynamic> item) {
    return (item['subtitle'] ?? item['sub_title'] ?? item['SubTitle'] ?? '')
        .toString();
  }

  static String resolveDescription(Map<String, dynamic> item) {
    return (item['description'] ?? item['Description'] ?? '').toString();
  }

  static String resolveIconName(Map<String, dynamic> item) {
    return (item['iconname'] ?? item['icon_name'] ?? item['IconName'] ?? '')
        .toString();
  }

  static String resolveDate(Map<String, dynamic> item) {
    return (item['date'] ?? item['Date'] ?? '').toString();
  }

  static double resolveScore(Map<String, dynamic> item) {
    final value = item['score'] ?? item['Score'] ?? 0;
    return double.tryParse(value.toString()) ?? 0.0;
  }

  static String resolveNameLeft(Map<String, dynamic> item) {
    return (item['nameleft'] ?? item['name_left'] ?? '').toString();
  }

  static String resolveNameRight(Map<String, dynamic> item) {
    return (item['nameright'] ?? item['name_right'] ?? '').toString();
  }
}
