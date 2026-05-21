import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/filter.dart';

Filter mapFilter(Map<String, dynamic> item) {
  return Filter(
    id: ApiObject.resolveID(item),
    name: ApiObject.resolveName(item),
  );
}
