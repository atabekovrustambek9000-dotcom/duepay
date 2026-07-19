

import '../../../service/translation_service.dart';

extension TranslationExtension on String {
  String trns() => TranslationService().get(this);
}
