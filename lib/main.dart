import 'package:dropme_task/login/login_screen.dart';
import 'package:dropme_task/shared/network/local/cache_helper.dart';
import 'package:dropme_task/shared/styles/themes.dart';
import 'package:flutter/material.dart';

import 'onboarding/onboard_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CacheHelper.init();
  bool? onboard = await CacheHelper.getData(key: 'onboarding');
  Widget widget;

  if (onboard != null) {
    widget = LoginScreen();
  } else {
    widget = OnboardScreen();
  }

  runApp(MyApp(
    startWidget: widget,
  ));
}

class MyApp extends StatelessWidget {
  final Widget? startWidget;
  const MyApp({super.key, this.startWidget});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: light,
      themeMode: ThemeMode.light,
      home: startWidget,
    );
  }
}
