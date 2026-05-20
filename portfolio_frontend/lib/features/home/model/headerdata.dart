import 'package:flutter/material.dart';

class HeaderData {
  final String name;
  final String imageUrl;
  final IconData icon;

  const HeaderData({
    required this.name,
    required this.imageUrl,
    required this.icon,
  });
}

const HeaderData headerdata = HeaderData(
  name: 'Portfolio',
  imageUrl: 'assets/images/profile.png',
  icon: Icons.search,
);
