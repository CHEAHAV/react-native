import 'package:flutter/material.dart';
import 'package:portfolio/features/home/model/headerdata.dart';
import 'package:portfolio/features/skill/controller/dev_story.dart';
import 'package:portfolio/features/skill/controller/skill_repository.dart';
import 'package:portfolio/features/skill/model/skill_content.dart';
import 'package:portfolio/shared/components/divider.dart';
import 'package:portfolio/shared/components/profile_card.dart';
import 'package:portfolio/features/skill/controller/detailed_expertise_card.dart';
import 'package:portfolio/shared/components/skill_title.dart';
import 'package:portfolio/shared/style/style.dart';
import 'package:portfolio/shared/theme/colors.dart';

class SkillPage extends StatefulWidget {
  const SkillPage({super.key});

  @override
  State<SkillPage> createState() => _SkillPageState();
}

class _SkillPageState extends State<SkillPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeIn;
  late Future<SkillContent> _skillContentFuture;
  InfoContent? _info;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..forward();
    _fadeIn = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _skillContentFuture = _loadSkillContent();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<SkillContent> _loadSkillContent() {
    return SkillRepository().loadSkillContent();
  }

  void _retryLoadSkillContent() {
    setState(() {
      _skillContentFuture = _loadSkillContent();
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {
          _skillContentFuture = _loadSkillContent();
        });
        await _skillContentFuture;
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
              SizedBox(width: 105),
              Text(
                headerdata[1].name,
                style: AppStyle.headline1.copyWith(fontSize: 18),
              ),
            ],
          ),
          actions: [
            IconButton(onPressed: () {}, icon: Icon(headerdata[1].icon)),
          ],
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: AppDivider(),
          ),
        ),
        body: FadeTransition(
          opacity: _fadeIn,
          child: FutureBuilder<SkillContent>(
            future: _skillContentFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return _SkillMessage(
                  title: 'Backend connection failed',
                  message:
                      'Start the backend and check API_BASE_URL, then try again.',
                  actionLabel: 'Try again',
                  onActionPressed: _retryLoadSkillContent,
                );
              }

              final content = snapshot.data;
              if (content == null || content.isEmpty) {
                return const _SkillMessage(
                  title: 'No backend skill data yet',
                  message:
                      'Add active teach stack, skill, or story records first.',
                );
              }

              final teachStack = content.teachStack.isNotEmpty
                  ? content.teachStack.first
                  : null;

              final info = content.info.isNotEmpty ? content.info.first : null;

              if (_info == null && content.info.isNotEmpty) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  setState(() => _info = content.info.first);
                });
              }

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 32,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [AppColors.accent, Color(0xFFB0C4FF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ).createShader(bounds),
                      child: const Text(
                        'My Tech Stack',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 36),
                    if (teachStack != null && info != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SkillTile(
                            assetPath: teachStack.imageLeft,
                            label: teachStack.nameLeft.toUpperCase(),
                          ),
                          const SizedBox(width: 12),
                          ProfileCard(assetPath: info.image),
                          const SizedBox(width: 12),
                          SkillTile(
                            assetPath: teachStack.imageRight,
                            label: teachStack.nameRight.toUpperCase(),
                          ),
                        ],
                      ),
                    const SizedBox(height: 28),
                    Text(
                      info!.name,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.3,
                        shadows: [
                          Shadow(
                            color: AppColors.accent.withValues(alpha: 0.3),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    DetailedExpertiseCard(
                      skills: content.skill,
                      projects: content.project,
                      certifications: content.certification,
                    ),
                    const SizedBox(height: 20),
                    DevStory(stories: content.story),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SkillMessage extends StatelessWidget {
  const _SkillMessage({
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
