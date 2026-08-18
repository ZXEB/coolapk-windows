import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:window_manager/window_manager.dart';

import 'theme/app_theme.dart';
import 'logic/utils/storage_util.dart';
import 'views/shell/shell_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Desktop Window Setup
  if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
    try {
      await windowManager.ensureInitialized();
      WindowOptions windowOptions = const WindowOptions(
        size: Size(1100, 780),
        minimumSize: Size(900, 600),
        center: true,
        title: '酷安 · Coolapk for Windows',
      );
      windowManager.waitUntilReadyToShow(windowOptions, () async {
        await windowManager.show();
        await windowManager.focus();
      });
    } catch (_) {}
  }

  // Storage initialization
  await StorageUtil.init();

  runApp(const CoolapkApp());
}

class CoolapkApp extends StatelessWidget {
  const CoolapkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: '酷安 · Coolapk for Windows',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      navigatorObservers: [FlutterSmartDialog.observer],
      builder: FlutterSmartDialog.init(),
      home: const ShellView(),
    );
  }
}
