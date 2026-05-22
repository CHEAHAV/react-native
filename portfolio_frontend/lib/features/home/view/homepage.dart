import 'package:flutter/material.dart';
import 'package:portfolio/api/repository/api_repository.dart';
import 'package:portfolio/api/core/api_image.dart';
import 'package:portfolio/api/model/api_model.dart';
import 'package:portfolio/api/model/info.dart';
import 'package:portfolio/features/home/model/headerdata.dart';
import 'package:portfolio/shared/components/app_avatar.dart';
import 'package:portfolio/shared/components/appsearch_bar.dart';
import 'package:portfolio/shared/components/divider.dart';
import 'package:portfolio/shared/components/text_button.dart';
import 'package:portfolio/shared/style/style.dart';
import 'package:portfolio/shared/theme/colors.dart';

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
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage: _info != null
                    ? NetworkImage(_info!.image)
                    : null,
                radius: 20,
                child: _info == null
                    ? const Icon(Icons.person, size: 20)
                    : null,
              ),
              const SizedBox(width: 80),
              Text(
                headerdata[0].name,
                style: AppStyle.headline1.copyWith(fontSize: 18),
              ),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(headerdata[0].icon)),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: AppDivider(),
          ),
        ),
        body: FadeTransition(
          opacity: fadeIn,
          child: FutureBuilder<ApiModel>(
            future: apiModelFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return _HomeMessage(
                  title: 'Backend connection failed',
                  message:
                      'Start the backend and check API_BASE_URL, then try again.',
                  actionLabel: 'Try again',
                  onActionPressed: _retryLoadHomeContent,
                );
              }

              final content = snapshot.data;
              if (content == null || content.isEmpty) {
                return const _HomeMessage(
                  title: 'No backend data yet',
                  message: 'Add active home records in the backend first.',
                );
              }
              final filters = content.filter;
              final mycore = content.mycore;
              final projects = content.project;
              final info = content.info.isNotEmpty ? content.info.first : null;
              if (info == null) {
                return const _HomeMessage(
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
                      if (filters.isNotEmpty)
                        SizedBox(
                          height: 35,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: filters.length,
                            itemBuilder: (context, index) {
                              final filter = filters[index];
                              return Container(
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.cardColor,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColors.borderColor,
                                  ),
                                ),
                                // FIX: use typed field, not cast to String
                                child: Text(
                                  filter.name,
                                  style: AppStyle.label,
                                ),
                              );
                            },
                          ),
                        ),
                      const SizedBox(height: 10),
                      Container(
                        height: 460,
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(color: AppColors.cardColor),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // FIX: use typed Info fields directly
                              Text(
                                info.name,
                                style: AppStyle.headline1,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                info.description,
                                style: AppStyle.headline3,
                              ),
                              const SizedBox(height: 10),
                              AppTextButton(
                                text: 'Contact Me',
                                onPressed: () {},
                                icon: Icons.arrow_forward_ios,
                              ),
                              const SizedBox(height: 20),
                              Center(
                                child: AppAvatar(
                                  imageUrl: info.image,
                                  radius: 120,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      if (mycore.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        Text("My Core Competencies", style: AppStyle.headline3),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 80,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: mycore.length,
                            itemBuilder: (context, index) {
                              // FIX: typed MyCore object
                              final item = mycore[index];
                              return Container(
                                width: 140,
                                margin: const EdgeInsets.only(right: 8),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.cardColor,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColors.borderColor,
                                  ),
                                ),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image(
                                      image: imageProviderFor(
                                        item.image,
                                        fallbackAsset:
                                            'assets/icons/backend.png',
                                      ),
                                      width: 24,
                                      height: 24,
                                      errorBuilder:
                                          (context, error, stackTrace) {
                                        return Image.asset(
                                          'assets/icons/backend.png',
                                          width: 24,
                                          height: 24,
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.name,
                                      style: AppStyle.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                      if (projects.isNotEmpty) ...[
                        const SizedBox(height: 10),
                        Text("Featured Project", style: AppStyle.headline3),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          child: ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: projects.length,
                            itemBuilder: (context, index) {
                              final item = projects[index];
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: AppColors.cardColor,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: AppColors.borderColor,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image(
                                        image: imageProviderFor(
                                          item.image,
                                          fallbackAsset:
                                              'assets/images/computer.png',
                                        ),
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                          return Image.asset(
                                            'assets/images/computer.png',
                                            width: 90,
                                            height: 90,
                                            fit: BoxFit.cover,
                                          );
                                        },
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            style: AppStyle.bodyLarge.copyWith(
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            item.description,
                                            style: AppStyle.bodyMedium,
                                            maxLines: 3,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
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

class _HomeMessage extends StatelessWidget {
  const _HomeMessage({
    required this.title,
    required this.message,
    this.actionLabel,
    this.onActionPressed,
  });

  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(title, style: AppStyle.headline3, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(
              message,
              style: AppStyle.bodyMedium,
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onActionPressed != null) ...[
              const SizedBox(height: 16),
              AppTextButton(
                text: actionLabel!,
                onPressed: onActionPressed!,
                icon: Icons.refresh,
              ),
            ],
          ],
        ),
      ),
    );
  }
}