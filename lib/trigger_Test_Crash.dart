import 'package:flutter/foundation.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';

void triggerTestCrash() {
  if (kDebugMode) {
    FirebaseCrashlytics.instance.crash();
  } else {
    print('Test crash not allowed in release mode.');
  }
}
