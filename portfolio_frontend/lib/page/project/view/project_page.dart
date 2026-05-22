import 'package:flutter/material.dart';
import 'package:portfolio/api/model/info.dart';
import 'package:portfolio/shared/components/myapp_bar.dart';

class ProjectPage extends StatefulWidget {
  const ProjectPage({super.key});

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> {
  Info? _info;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MyAppBar(info: _info, index: 4),
      body: Center(
        
      ),
    );
  }
}
