class HomeContent {
  const HomeContent({
    required this.filters,
    required this.info,
    required this.mycore,
    required this.project,
  });

  final List<String> filters;
  final Map<String, dynamic>? info;
  final List<Map<String, dynamic>> mycore;
  final List<Map<String, dynamic>> project;

  bool get isEmpty =>
      filters.isEmpty && info == null && mycore.isEmpty && project.isEmpty;
}
