import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'app/presentation/dependency_injection/user_di.dart';
import 'app/presentation/pages/user_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  usePathUrlStrategy();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserDI.buildUserProvider())],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Clean Architecture + Provider',
        initialRoute: '/users',
        routes: {'/users': (_) => const UserPage()},
      ),
    );
  }
}
