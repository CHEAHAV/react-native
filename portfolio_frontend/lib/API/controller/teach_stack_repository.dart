import 'package:portfolio/API/core/api_image.dart';
import 'package:portfolio/API/core/api_object.dart';
import 'package:portfolio/API/model/teach_stack.dart';

TeachStack mapTeachStack(Map<String, dynamic> item) {
  return TeachStack(
    nameleft: ApiObject.resolveNameLeft(item),
    imageleft: resolveImageLeft(item),
    nameright: ApiObject.resolveNameRight(item),
    imageright: resolveImageRight(item),
  );
}
