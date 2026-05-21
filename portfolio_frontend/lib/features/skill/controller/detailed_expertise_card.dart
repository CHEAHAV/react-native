import 'package:flutter/material.dart';
import 'package:portfolio/core/api_image.dart';
import 'package:portfolio/features/skill/model/skill_item.dart';
import 'package:portfolio/features/skill/controller/full_width_skill.dart';
import 'package:portfolio/features/skill/controller/skill_pair.dart';
import 'package:portfolio/shared/style/style.dart';
import 'package:portfolio/shared/components/tab_bar.dart';
import 'package:portfolio/shared/theme/colors.dart';

class DetailedExpertiseCard extends StatefulWidget {
  const DetailedExpertiseCard({
    super.key,
    required this.skills,
    required this.projects,
    required this.certifications,
  });

  final List<SkillItem> skills;
  final List<Map<String, dynamic>> projects;
  final List<Map<String, dynamic>> certifications;

  @override
  State<DetailedExpertiseCard> createState() => _DetailedExpertiseCardState();
}

class _DetailedExpertiseCardState extends State<DetailedExpertiseCard>
    with TickerProviderStateMixin {
  int selectedTab = 0;
  late List<AnimationController> _barControllers;
  late List<Animation<double>> _barAnimations;

  @override
  void initState() {
    super.initState();
    _setupAnimations(widget.skills.length);
  }

  @override
  void didUpdateWidget(covariant DetailedExpertiseCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.skills.length != widget.skills.length) {
      for (final c in _barControllers) {
        c.dispose();
      }
      _setupAnimations(widget.skills.length);
    }
  }

  void _setupAnimations(int count) {
    _barControllers = List.generate(
      count,
      (i) => AnimationController(
        vsync: this,
        duration: Duration(milliseconds: 700 + i * 150),
      ),
    );
    _barAnimations = _barControllers
        .map((c) => CurvedAnimation(parent: c, curve: Curves.easeOutCubic))
        .toList();

    for (int i = 0; i < _barControllers.length; i++) {
      Future.delayed(Duration(milliseconds: i * 120), () {
        if (mounted) _barControllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (final c in _barControllers) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final skills = widget.skills;
    final projects = widget.projects;
    final certifications = widget.certifications;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            detail,
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 22,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.2,
            ),
          ),
          const SizedBox(height: 16),

          ExpertiseTabBar(
            onTabSelected: (i) => setState(() => selectedTab = i),
          ),
          const SizedBox(height: 20),

          if (selectedTab == 0)
            _SkillList(skills: skills, animations: _barAnimations),
          if (selectedTab == 1) _ProjectList(projects: projects),
          if (selectedTab == 2)
            CertificationList(certifications: certifications),
          if (selectedTab > 2)
            const Text(
              'No backend data for this tab yet.',
              style: TextStyle(color: AppColors.textSub, fontSize: 13),
            ),
        ],
      ),
    );
  }
}

class _SkillList extends StatelessWidget {
  const _SkillList({required this.skills, required this.animations});

  final List<SkillItem> skills;
  final List<Animation<double>> animations;

  @override
  Widget build(BuildContext context) {
    if (skills.isEmpty) {
      return const Text(
        'No backend skills yet.',
        style: TextStyle(color: AppColors.textSub, fontSize: 13),
      );
    }

    return Column(
      children: [
        if (skills.length == 1)
          FullWidthSkill(
            skillItem: skills[0],
            index: 0,
            barAnimation: animations[0],
          ),
        if (skills.length >= 2)
          SkillPair(
            left: skills[0],
            right: skills[1],
            leftAnimation: animations[0],
            rightAnimation: animations[1],
          ),
        ...List.generate(
          skills.length > 2 ? skills.length - 2 : 0,
          (i) => FullWidthSkill(
            skillItem: skills[i + 2],
            index: i + 2,
            barAnimation: animations[i + 2],
          ),
        ),
      ],
    );
  }
}

class _ProjectList extends StatelessWidget {
  const _ProjectList({required this.projects});

  final List<Map<String, dynamic>> projects;

  @override
  Widget build(BuildContext context) {
    if (projects.isEmpty) {
      return const Text(
        'No backend projects yet.',
        style: TextStyle(color: AppColors.textSub, fontSize: 13),
      );
    }

    return Column(
      children: List.generate(projects.length, (index) {
        final item = projects[index];
        return Container(
          margin: EdgeInsets.only(
            bottom: index == projects.length - 1 ? 0 : 12,
          ),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.borderColor),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image(
                  image: imageProviderFor(
                    item['image'] as String,
                    fallbackAsset: 'assets/images/computer.png',
                  ),
                  width: 90,
                  height: 90,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['name'] as String,
                      style: AppStyle.bodyLarge.copyWith(
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 6),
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
      }),
    );
  }
}
class CertificationList extends StatelessWidget {
  const CertificationList({super.key, required this.certifications});
  final List<Map<String, dynamic>> certifications;

  @override
  Widget build(BuildContext context) {
    if (certifications.isEmpty) {
      return const Text(
        'No backend projects yet.',
        style: TextStyle(color: AppColors.textSub, fontSize: 13),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(certifications.length, (index) {
        final item = certifications[index];
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            width: double.infinity, 
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppStyle.radiusLg),
              border: Border.all(color: AppColors.divider, width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.32),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.bgTile,
                    borderRadius: BorderRadius.circular(AppStyle.radiusMd),
                    border: Border.all(color: AppColors.tileBorder),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(9),
                    child: Image(
                      image: imageProviderFor(
                        item['icon'] as String,
                        fallbackAsset: 'assets/images/computer.png',
                      ),
                      color: AppColors.accent,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          'assets/icons/resume.png',
                          color: AppColors.accent,
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  item['name'] as String,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppStyle.bodyLarge.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  item['title'] as String,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: AppStyle.bodySmall.copyWith(
                    color: AppColors.textSub,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}