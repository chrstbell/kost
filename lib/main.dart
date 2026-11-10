import 'package:flutter/material.dart';

import '/helpers/user_info.dart';
import 'theme.dart';
import 'ui/beranda.dart';
import '/ui/login.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  var token = await UserInfo().getToken();
  print(token);
  runApp(
    (MaterialApp(
      title: "KosKu",
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: token == null ? Login() : Beranda(),
    )),
  );
}
