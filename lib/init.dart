import 'package:attedence_system/app/dependency_injection.dart';
import 'package:flutter/material.dart';

Future init() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupLocator();
}
