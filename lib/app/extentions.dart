import 'dart:ffi';

import 'package:ishop/app/constants.dart';
import 'package:ishop/domain/models/models.dart';

extension NotNullString on String? {
  String orEmpty() {
    if (this == null) {
      return Constants.EMPTY;
    } else {
      return this!;
    }
  }
}

extension NotNullInteger on int? {
  int orZero() {
    if (this == null) {
      return Constants.IZERO;
    } else {
      return this!;
    }
  }
}

extension NotNullDouble on double? {
  double orZero() {
    if (this == null) {
      return Constants.DZERO;
    } else {
      return this!;
    }
  }
}

extension NotNullBool on bool? {
  bool orFalse() {
    if (this == null) {
      return false;
    }
    return this!;
  }
}
