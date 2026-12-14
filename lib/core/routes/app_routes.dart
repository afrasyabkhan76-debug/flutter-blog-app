import 'package:flutter/material.dart';

import '../../features/splash/screens/splash_screen.dart';
import '../../features/onboarding/presentation/screens/topic_selection_screen.dart';
import '../../features/onboarding/presentation/screens/welcome_screen.dart';
import '../../features/auth/presentation/screens/email_login_screen.dart';
import '../../features/auth/presentation/screens/password_login_screen.dart';
import '../../features/auth/presentation/screens/verification_screen.dart';
import '../../features/auth/presentation/screens/reset_password_screen.dart';
import '../../features/profile/presentation/screens/start_profile_screen.dart';
import '../../features/profile/presentation/screens/my_profile_screen.dart';
import '../../features/subscription/presentation/screens/subscription_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/blog/presentation/screens/blog_details_screen.dart';
import '../../features/comments/presentation/screens/comments_screen.dart';
import '../../features/comments/presentation/screens/type_comment_screen.dart';
import '../../features/comments/presentation/screens/reply_comment_screen.dart';
import '../../features/settings/presentation/screens/display_settings_screen.dart';
import '../../features/settings/presentation/screens/night_light_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String topics = '/topics';
  static const String welcome = '/welcome';
  static const String emailLogin = '/email-login';
  static const String passwordLogin = '/password-login';
  static const String verification = '/verification';
  static const String resetPassword = '/reset-password';
  static const String startProfile = '/start-profile';
  static const String subscription = '/subscription';
  static const String home = '/home';
  static const String blogDetails = '/blog-details';
  static const String profile = '/profile';
  static const String comments = '/comments';
  static const String typeComment = '/type-comment';
  static const String replyComment = '/reply-comment';
  static const String displaySettings = '/display-settings';
  static const String nightLight = '/night-light';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _page(const SplashScreen());

      case topics:
        return _page(const TopicSelectionScreen());

      case welcome:
        return _page(const WelcomeScreen());

      case emailLogin:
        return _page(const EmailLoginScreen());

      case passwordLogin:
        final email = settings.arguments as String? ?? '';
        return _page(PasswordLoginScreen(email: email));

      case verification:
        final email = settings.arguments as String? ?? '';
        return _page(VerificationScreen(email: email));

      case resetPassword:
        return _page(const ResetPasswordScreen());

      case startProfile:
        return _page(const StartProfileScreen());

      case subscription:
        return _page(const SubscriptionScreen());

      case home:
        return _page(const HomeScreen());

      case blogDetails:
        return _page(const BlogDetailsScreen());

      case profile:
        return _page(const MyProfileScreen());

      case comments:
        return _page(const CommentsScreen());

      case typeComment:
        return _page(const TypeCommentScreen());

      case replyComment:
        final name = settings.arguments as String? ?? 'Adam Shafi';
        return _page(ReplyCommentScreen(commenterName: name));

      case displaySettings:
        return _page(const DisplaySettingsScreen());

      case nightLight:
        return _page(const NightLightScreen());

      default:
        return _page(
          const Scaffold(
            body: Center(
              child: Text('Page not found'),
            ),
          ),
        );
    }
  }

  static MaterialPageRoute<dynamic> _page(Widget page) {
    return MaterialPageRoute<dynamic>(
      builder: (_) => page,
    );
  }
}
