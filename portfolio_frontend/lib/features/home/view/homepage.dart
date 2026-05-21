import 'package:flutter/material.dart';
import 'package:portfolio/core/api_image.dart';
import 'package:portfolio/features/home/controller/home_repository.dart';
import 'package:portfolio/features/home/model/headerdata.dart';
import 'package:portfolio/features/home/model/home_content.dart';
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
  late Future<HomeContent> homeContentFuture;
  Map<String, dynamic>? _info;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    fadeIn = CurvedAnimation(parent: controller, curve: Curves.easeOut);
    homeContentFuture = _loadHomeContent();
  }

  @override
  void dispose() {
    controller.dispose();
    searchController.dispose();
    super.dispose();
  }

  Future<HomeContent> _loadHomeContent() {
    return HomeRepository().loadHomeContent();
  }

  void _retryLoadHomeContent() {
    setState(() {
      homeContentFuture = _loadHomeContent();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          homeContentFuture = _loadHomeContent();
        });
        await homeContentFuture;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              CircleAvatar(
                backgroundImage: _info != null
                    ? NetworkImage(_info!['image'] as String)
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
          actions: [IconButton(onPressed: () {}, icon: Icon(headerdata[0].icon))],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: AppDivider(),
          ),
        ),
        body: FadeTransition(
          opacity: fadeIn,
          child: FutureBuilder<HomeContent>(
            future: homeContentFuture,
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

              final filters = content.filters;
              final mycore = content.mycore;
              final projects = content.project;
              final info = content.info;
              if (_info == null && info != null) {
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
                      SizedBox(height: 10),
                      if (filters.isNotEmpty)
                        SizedBox(
                          height: 35,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: filters.length,
                            itemBuilder: (context, index) {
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
                                child: Text(
                                  filters[index],
                                  style: AppStyle.label,
                                ),
                              );
                            },
                          ),
                        ),
                      SizedBox(height: 10),
                      if (info != null)
                        Container(
                          height: 460,
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(color: AppColors.cardColor),
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  info['name'] as String,
                                  style: AppStyle.headline1,
                                ),
                                SizedBox(height: 10),
                                Text(
                                  info['description'] as String,
                                  style: AppStyle.headline3,
                                ),
                                SizedBox(height: 10),
                                AppTextButton(
                                  text: info['button'] as String,
                                  onPressed: () {},
                                  icon: Icons.arrow_forward_ios,
                                ),
                                SizedBox(height: 20),
                                Center(
                                  child: AppAvatar(
                                    imageUrl: info['image'] as String,
                                    radius: 120,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      if (mycore.isNotEmpty) ...[
                        SizedBox(height: 20),
                        Text("My Core Competencies", style: AppStyle.headline3),
                        SizedBox(height: 10),
                        SizedBox(
                          height: 80,
                          child: ListView.builder(
                            scrollDirection: Axis.horizontal,
                            itemCount: mycore.length,
                            itemBuilder: (context, index) {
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
                                        item['image'] as String,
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
                                    SizedBox(height: 4),
                                    Text(
                                      item['name'] as String,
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
                        SizedBox(height: 10),
                        Text("Featured Project", style: AppStyle.headline3),
                        SizedBox(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(12),
                                        child: Image(
                                          image: imageProviderFor(
                                            item['image'] as String,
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
                                      SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item['name'] as String,
                                              style: AppStyle.bodyLarge
                                                  .copyWith(
                                                    fontWeight: FontWeight.w700,
                                                    color:
                                                        AppColors.textPrimary,
                                                  ),
                                            ),
                                            SizedBox(height: 6),
                                            Text(
                                              item['description'] as String,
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
