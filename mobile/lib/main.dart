import 'package:flutter/services.dart';
import 'package:jet_order/app.dart';
import 'package:jet_order/app/core/dependencies/injection.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(statusBarColor: Color(0x00000000), statusBarIconBrightness: Brightness.dark));
  await configureDependencies();
  runApp(const JetOrderApp());
}
