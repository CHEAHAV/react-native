import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/certification.dart';

Certification mapCertification(Map<String, dynamic> item) {
  return Certification(
    id: ApiObject.resolveID(item),
    name: ApiObject.resolveName(item),
    title: ApiObject.resolveTitle(item),
    icon: resolveIcon(item),
  );
}
