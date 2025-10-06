
import 'package:get/get.dart';
import '../features/auth/views/login_screen.dart';
import '../features/auth/views/otp_verification_page.dart';
import '../features/auth/views/reset_password_screen.dart';
import '../features/auth/views/sign_up_screen.dart';
import '../features/auth/views/sing_in.dart';
import '../features/auth/views/verify_email_screen.dart';
import '../features/splash/splash_screen.dart';
import '../features/user_profile/views/about_us.dart';
import '../features/user_profile/views/my_account_page.dart';
import '../features/user_profile/views/profile_screen.dart';
import '../features/user_profile/views/help_and_support_screen.dart';
import '../features/user_profile/views/privacy_policy_screen.dart';
import 'app_routes.dart';

List<GetPage> appRootRoutesFile = <GetPage>[
  GetPage(name: AppRoutes.initial, page: () => const SplashScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.login, page: () =>  LoginScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.singIn, page: () =>  SignInScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.register, page: () => const SignUpScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.verifyEmail, page: () =>  VerifyEmailScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.verifyCodePage, page: () =>  OtpVerificationPage(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.resetPassword, page: () =>  const ResetPasswordScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.profile, page: () => const ProfileScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.myAccount, page: () => const MyProfilePage(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.helpAndSupport, page: () => const HelpAndSupportScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.privacyPolicy, page: () => const PrivacyPolicyScreen(), transition: Transition.rightToLeftWithFade, ),
  GetPage(name: AppRoutes.aboutUs, page: () => const AboutUs(), transition: Transition.rightToLeftWithFade, ),
];