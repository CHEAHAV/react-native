import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/contact_me.dart';

ContactMe mapContactMe(Map<String, dynamic> item) {
  return ContactMe(
    id: ApiObject.resolveID(item),
    name: ApiObject.resolveName(item),
    description: ApiObject.resolveDescription(item),
    icon: resolveIcon(item),
  );
}
