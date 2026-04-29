import 'package:flutter/material.dart';

import '../presentation/chat_screen/chat_screen.dart';
import '../presentation/discovery_screen/discovery_screen.dart';
import '../presentation/sign_up_login_screen/sign_up_login_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String signUpLoginScreen = '/sign-up-login-screen';
  static const String discoveryScreen = '/discovery-screen';
  static const String chatScreen = '/chat-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SignUpLoginScreen(),
    signUpLoginScreen: (context) => const SignUpLoginScreen(),
    discoveryScreen: (context) => const DiscoveryScreen(),
    chatScreen: (context) => const ChatScreen(),
  };
}
