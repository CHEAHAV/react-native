import 'package:flutter/material.dart';
import 'package:portfolio/api/model/api_model.dart';
import 'package:portfolio/api/model/info.dart';
import 'package:portfolio/api/repository/api_repository.dart';
import 'package:portfolio/features/home/model/headerdata.dart';
import 'package:portfolio/features/profile/controller/contace_button.dart';
import 'package:portfolio/features/profile/controller/experience_controller.dart';
import 'package:portfolio/features/profile/controller/experience_history.dart';
import 'package:portfolio/features/profile/controller/career_timeline.dart';
import 'package:portfolio/features/profile/controller/profile_controller.dart';
import 'package:portfolio/features/profile/controller/resume_button.dart';
import 'package:portfolio/features/profile/controller/study_timeline.dart';
import 'package:portfolio/shared/components/divider.dart';
import 'package:portfolio/shared/style/style.dart';
import 'package:portfolio/shared/theme/colors.dart';
import 'package:portfolio/features/profile/controller/certification.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late Future<ApiModel> apiModelFuture;
  Info? _info;

  @override
  void initState() {
    super.initState();
    apiModelFuture = loadApiModel();
  }

  Future<ApiModel> loadApiModel() {
    return ApiRepository().loadApiModel();
  }

  void _retryLoadProfileContent() {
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
        backgroundColor: AppColors.bgDeep,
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
              const SizedBox(width: 90),
              Text(
                headerdata[3].name,
                style: AppStyle.headline1.copyWith(fontSize: 18),
              ),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(headerdata[3].icon)),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(2),
            child: AppDivider(),
          ),
        ),
        body: FutureBuilder<ApiModel>(
          future: apiModelFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return _ProfileMessage(
                title: 'Backend connection failed',
                message:
                    'Start the backend and check API_BASE_URL, then try again.',
                actionLabel: 'Try again',
                onActionPressed: _retryLoadProfileContent,
              );
            }

            final content = snapshot.data;
            if (content == null || content.isEmpty) {
              return const _ProfileMessage(
                title: 'No backend profile data yet',
                message:
                    'Add active info, story, study, career, or certification records first.',
              );
            }

            final info = content.info.isNotEmpty ? content.info.first : null;
            if (info == null) {
              return const _ProfileMessage(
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
                  children: [
                    const SizedBox(height: 30),
                    ProfileController(image: info.image),
                    const SizedBox(height: 16),
                    Text(
                      info.name,
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      info.description.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.5,
                      ),
                    ),
                    const SizedBox(height: 24),
                    const ExperienceController(),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          Expanded(child: ResumeButton()),
                          const SizedBox(width: 12),
                          Expanded(child: ContaceButton()),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    ExperienceHistory(stories: content.story),
                    if (content.study.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      const _SectionTitle(
                        icon: Icons.school,
                        title: 'Study Timeline',
                      ),
                      const SizedBox(height: 10),
                      StudyTimeline(items: content.study),
                    ],
                    if (content.career.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      const _SectionTitle(
                        icon: Icons.work,
                        title: 'Career Timeline',
                      ),
                      const SizedBox(height: 10),
                      CareerTimeline(items: content.career),
                    ],
                    if (content.certification.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      const _SectionTitle(
                        icon: Icons.verified,
                        title: 'Certifications',
                      ),
                      const SizedBox(height: 10),
                      // FIX: use renamed widget CertificationCard
                      CertificationCard(items: content.certification),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.accent),
        const SizedBox(width: 5),
        Text(
          '// $title',
          style: AppStyle.labelLarge.copyWith(color: AppColors.accent),
        ),
      ],
    );
  }
}

class _ProfileMessage extends StatelessWidget {
  const _ProfileMessage({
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
              TextButton.icon(
                onPressed: onActionPressed,
                icon: const Icon(Icons.refresh),
                label: Text(actionLabel!),
              ),
            ],
          ],
        ),
      ),
    );
  }
}