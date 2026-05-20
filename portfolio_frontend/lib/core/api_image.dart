import 'package:flutter/material.dart';

bool isNetworkImage(String image) {
  return image.startsWith('http://') || image.startsWith('https://');
}

ImageProvider imageProviderFor(String image, {required String fallbackAsset}) {
  if (image.isEmpty) {
    return AssetImage(fallbackAsset);
  }

  if (isNetworkImage(image)) {
    return NetworkImage(image);
  }

  return AssetImage(image);
}
