# Firebase Crashlytics App

একটি Flutter অ্যাপ যা **Firebase Crashlytics** ব্যবহার করে রিয়েল-টাইম ক্র্যাশ রিপোর্টিং এবং এরর ট্র্যাকিং-এর জন্য।

---

## 1️⃣ পরিচিতি

**Firebase Crashlytics** হলো একটি real-time crash reporting tool, যা ডেভেলপারদের সাহায্য করে:

- অ্যাপে ক্র্যাশ ধরতে
- এরর analyze করতে
- দ্রুত fix করতে

এটি ইউজারের ডিভাইসে ঘটে যাওয়া সমস্যার বাস্তব তথ্য প্রদান করে।

---

## 2️⃣ কেন Firebase Crashlytics ব্যবহার করবেন?

- **রিয়েল-টাইম রিপোর্টিং** → ইউজারের ক্র্যাশ সঙ্গে সঙ্গে দেখুন।
- **ক্র্যাশ প্রায়োরিটি** → বেশি মানুষ affected হলে priority বেশি।
- **ডিটেইল ইনফরমেশন** → Stack trace, OS, Device, App version ইত্যাদি।
- **সহজ ইন্টিগ্রেশন** → FlutterFire CLI দিয়ে সহজে integrate করা যায়।

---

## 3️⃣ ইনস্টলেশন

### ধাপ ১: Dependencies যোগ করুন

`pubspec.yaml` এ যোগ করুন:

```yaml
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.0.0
  firebase_crashlytics: ^3.0.0


import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'todo_screen.dart';
import 'dart:async';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  // Flutter framework এর error ধরতে
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  // অন্য সব error ধরতে
  runZonedGuarded(() {
    runApp(MyApp());
  }, (error, stackTrace) {
    FirebaseCrashlytics.instance.recordError(error, stackTrace);
  });
}
