import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/social.dart';

Social mapSocial(Map<String, dynamic> item) => Social(
  id: ApiObject.resolveID(item),
  name: ApiObject.resolveName(item),
  icon: resolveIcon(item),
);
