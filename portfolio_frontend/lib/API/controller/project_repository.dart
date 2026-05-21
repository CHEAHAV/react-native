import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/project.dart';

Project mapProject(Map<String, dynamic> item) {
  return Project(
    id: ApiObject.resolveID(item),
    name: ApiObject.resolveName(item),
    description: ApiObject.resolveDescription(item),
    image: resolveImage(item),
  );
}
