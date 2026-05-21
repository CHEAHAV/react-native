import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/my_core.dart';

MyCore mapMyCore(Map<String, dynamic> item) => MyCore(
  id: ApiObject.resolveID(item),
  name: ApiObject.resolveName(item),
  image: resolveImage(item),
);
