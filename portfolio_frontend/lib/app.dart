import 'package:flutter/material.dart';
import 'package:portfolio/navigation/view/bottom_nav.dart';
import 'package:portfolio/page/certificate/view/certificate_detail_page.dart';
import 'package:portfolio/page/mycore/view/mycore_detail_page.dart';
import 'package:portfolio/page/project/view/project_detail_page.dart';
import 'package:portfolio/page/skill/view/skill_detail_page.dart';
import 'package:portfolio/routes/app_route.dart';
import 'package:portfolio/shared/theme/colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My App',
      home: const BottomNav(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Geist',
        scaffoldBackgroundColor: AppColors.bgDeep,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.accent,
          brightness: Brightness.dark,
          surface: AppColors.bgCard,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.bgCard,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          centerTitle: false,
          iconTheme: IconThemeData(color: AppColors.textPrimary),
        ),
      ),
      routes: {
        AppRoute.bottomNavRoute: (context) => const BottomNav(),
        AppRoute.contactRoute: (context) => const BottomNav(initialIndex: 2),
        AppRoute.profileRoute: (context) => const BottomNav(initialIndex: 3),
        AppRoute.projectRoute: (context) =>
            const ProjectDetailPage(projectModel: []),
        AppRoute.certificateRoute: (context) =>
            const CertificateDetailPage(actionButtonModel: []),
        AppRoute.skillRoute: (context) =>
            const SkillDetailPage(projectModel: []),
        AppRoute.mycoreRoute: (context) =>
            const MyCoreDetailPage(actionButtonModel: []),
      },
    );
  }
}
