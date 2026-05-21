import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/career.dart';

Career mapCareer(Map<String, dynamic> item) {
  return Career(
    id: ApiObject.resolveID(item),
    title: ApiObject.resolveTitle(item),
    subtitle: ApiObject.resolveDescription(item),
    description: ApiObject.resolveDescription(item),
    date: ApiObject.resolveDate(item),
  );
}
