import 'package:flutter/material.dart';

class ActionButtonModel {
  final IconData icon;
  final String label;

  const ActionButtonModel({required this.icon, required this.label});
}

const List<ActionButtonModel> actionButtonModel = [
  ActionButtonModel(icon: Icons.verified_outlined, label: 'Verify Credential'),
  ActionButtonModel(icon: Icons.download_outlined, label: 'Download PDF'),
];
