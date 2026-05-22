import 'package:flutter/material.dart';
import 'package:portfolio/api/repository/api_repository.dart';
import 'package:portfolio/api/model/api_model.dart';
import 'package:portfolio/api/model/info.dart';
import 'package:portfolio/features/home/controller/mycore_list.dart';
import 'package:portfolio/features/home/controller/myfilter.dart';
import 'package:portfolio/features/home/controller/myinfo.dart';
import 'package:portfolio/features/home/controller/myproject_list.dart';
import 'package:portfolio/shared/components/backend_message.dart';
import 'package:portfolio/shared/components/myapp_bar.dart';
import 'package:portfolio/shared/components/appsearch_bar.dart';
import 'package:portfolio/shared/style/style.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  final TextEditingController searchController = TextEditingController();
  late AnimationController controller;
  late Animation<double> fadeIn;
  late Future<ApiModel> apiModelFuture;
  Info? _info;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    fadeIn = CurvedAnimation(parent: controller, curve: Curves.easeOut);
    apiModelFuture = loadApiModel();
  }

  @override
  void dispose() {
    controller.dispose();
    searchController.dispose();
    super.dispose();
  }

  Future<ApiModel> loadApiModel() {
    return ApiRepository().loadApiModel();
  }

  void _retryLoadHomeContent() {
    setState(() {
      apiModelFuture = loadApiModel();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          apiModelFuture = loadApiModel();
        });
        await apiModelFuture;
      },
      child: Scaffold(
        appBar: MyAppBar(info: _info, index: 0),
        body: FadeTransition(
          opacity: fadeIn,
          child: FutureBuilder<ApiModel>(
            future: apiModelFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return BackendMessage(
                  title: 'Backend connection failed',
                  message:
                      'Start the backend and check API_BASE_URL, then try again.',
                  actionLabel: 'Try again',
                  onActionPressed: _retryLoadHomeContent,
                );
              }

              final content = snapshot.data;
              if (content == null || content.isEmpty) {
                return const BackendMessage(
                  title: 'No backend data yet',
                  message: 'Add active home records in the backend first.',
                );
              }
              final filters = content.filter;
              final mycore = content.mycore;
              final projects = content.project;
              final info = content.info.isNotEmpty ? content.info.first : null;
              if (info == null) {
                return const BackendMessage(
                  title: 'No profile info yet',
                  message: 'Add an info record in the backend first.',
                );
              }
              if (_info == null) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  setState(() => _info = info);
                });
              }

              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSearchBar(
                        controller: searchController,
                        hinttext: 'Search Projects & Skills...',
                        prefixicon: const Icon(Icons.search, size: 24),
                      ),
                      const SizedBox(height: 10),
                      if (filters.isNotEmpty) MyFilter(filters: filters),
                      const SizedBox(height: 10),
                      MyInfo(info: info),
                      if (mycore.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        Text("My Core Competencies", style: AppStyle.headline3),
                        const SizedBox(height: 10),
                        MyCoreList(mycore: mycore),
                      ],
                      if (projects.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text("Featured Project", style: AppStyle.headline3),
                        MyprojectList(projects: projects),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}