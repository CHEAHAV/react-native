import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/info.dart';

Info mapInfo(Map<String, dynamic> item) => Info(
  id: ApiObject.resolveID(item),
  name: ApiObject.resolveName(item),
  description: ApiObject.resolveDescription(item),
  image: resolveImage(item),
);
