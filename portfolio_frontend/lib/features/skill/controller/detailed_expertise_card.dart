import 'package:flutter/material.dart';
import 'package:portfolio/api/core/api_image.dart';
import 'package:portfolio/api/model/certification.dart';
import 'package:portfolio/api/model/project.dart';
import 'package:portfolio/api/model/skill.dart';
import 'package:portfolio/features/skill/model/skill_item.dart';
import 'package:portfolio/features/skill/controller/full_width_skill.dart';
import 'package:portfolio/features/skill/controller/skill_pair.dart';
import 'package:portfolio/shared/style/style.dart';
import 'package:portfolio/shared/components/tab_bar.dart';
import 'package:portfolio/shared/theme/colors.dart';

class DetailedExpertiseCard extends StatefulWidget {
  const DetailedExpertiseCard({
    super.key,
    required this.skill,
    required this.project,
    required this.certification,
  });

  final List<Skill> skill;
  final List<Project> project;
  final List<Certification> certification;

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
    _setupAnimations(widget.skill.length);
  }

  @override
  void didUpdateWidget(covariant DetailedExpertiseCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.skill.length != widget.skill.length) {
      for (final c in _barControllers) {
        c.dispose();
      }
      _setupAnimations(widget.skill.length);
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
    final skill = widget.skill;
    final project = widget.project;
    final certification = widget.certification;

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
            _SkillList(skill: skill, animations: _barAnimations),
          if (selectedTab == 1) _ProjectList(project: project),
          if (selectedTab == 2)
            CertificationList(certification: certification),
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
  const _SkillList({required this.skill, required this.animations});

  final List<Skill> skill;
  final List<Animation<double>> animations;

  @override
  Widget build(BuildContext context) {
    if (skill.isEmpty) {
      return const Text(
        'No backend skill yet.',
        style: TextStyle(color: AppColors.textSub, fontSize: 13),
      );
    }

    return Column(
      children: [
        if (skill.length == 1)
          FullWidthSkill(
            skill: skill[0],
            index: 0,
            barAnimation: animations[0],
          ),
        if (skill.length >= 2)
          SkillPair(
            left: skill[0],
            right: skill[1],
            leftAnimation: animations[0],
            rightAnimation: animations[1],
          ),
        ...List.generate(
          skill.length > 2 ? skill.length - 2 : 0,
          (i) => FullWidthSkill(
            skill: skill[i + 2],
            index: i + 2,
            barAnimation: animations[i + 2],
          ),
        ),
      ],
    );
  }
}

class _ProjectList extends StatelessWidget {
  const _ProjectList({required this.project});

  final List<Project> project;

  @override
  Widget build(BuildContext context) {
    if (project.isEmpty) {
      return const Text(
        'No backend project yet.',
        style: TextStyle(color: AppColors.textSub, fontSize: 13),
      );
    }

    return Column(
      children: List.generate(project.length, (index) {
        final item = project[index];
        return Container(
          margin: EdgeInsets.only(
            bottom: index == project.length - 1 ? 0 : 12,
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
                    item.image,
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
      }),
    );
  }
}
class CertificationList extends StatelessWidget {
  const CertificationList({super.key, required this.certification});
  final List<Certification> certification;

  @override
  Widget build(BuildContext context) {
    if (certification.isEmpty) {
      return const Text(
        'No backend project yet.',
        style: TextStyle(color: AppColors.textSub, fontSize: 13),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: List.generate(certification.length, (index) {
        final item = certification[index];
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
                        item.icon,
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
                  item.name,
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
                  item.title,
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