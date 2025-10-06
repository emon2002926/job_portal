// import 'dart:convert';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:meal_ai/core/api/endpoints.dart';
// import 'package:meal_ai/core/constants/app_string_consts.dart';
// import 'package:meal_ai/core/storage/app_storage.dart';
// import 'package:meal_ai/features/feedback/controllers/feedback_controller.dart';
// import 'package:meal_ai/features/home/controllers/profile_controller.dart';
// import 'package:meal_ai/features/splash/controllers/splash_controller.dart';
// import 'package:meal_ai/routes/routes_names.dart';
//
// class AuthController extends GetxController {
//   // final OnboardingController controller = Get.put(OnboardingController());
//   // final ProfileController profileController = Get.put(ProfileController());
//   // final FeedbackController feedbackController = Get.put(FeedbackController());
//
//   /// Google Sign-In instance
//   final GoogleSignIn _googleSignIn = GoogleSignIn(
//     scopes: ['email', 'profile'],
//     // ✅ iOS client ID from GoogleService-Info.plist
//     clientId:
//         '164262287398-o3mjmgu3jptmlccvrj6qoqe257aisr2c.apps.googleusercontent.com',
//     // ✅ Web client ID for backend verification
//     serverClientId:
//         '164262287398-7dipbjrt74par626r8re1lnpuo4d7pt5.apps.googleusercontent.com',
//   );
//
//   /// -------------------- GOOGLE LOGIN --------------------
//   Future<void> googleLogin() async {
//     try {
//       final account = await _googleSignIn.signIn();
//
//       // User cancelled login
//       if (account == null) {
//         Get.snackbar("Login Cancelled", "You didn’t complete Google Sign-In");
//         return;
//       }
//
//       // Authenticate
//       final auth = await account.authentication;
//
//       if (auth.idToken != null) {
//         final url = Uri.parse(Endpoints.GOOGLE_LOGIN);
//
//         final response = await http.post(
//           url,
//           headers: AppStrings.headers,
//           body: jsonEncode({
//             "id_token": auth.idToken,
//             "onboarding_data": {
//               "gender": controller.gender.value,
//               'cooking_frequency': controller.question2.value,
//               'cooking_for': controller.question3.value,
//               'cooking_time_weekday': controller.question4.value,
//               'dietary_preference': controller.question5.value,
//               'favorite_cuisines': controller.question6.value,
//             },
//           }),
//         );
//
//         if (response.statusCode == 200) {
//           final parsedJson = jsonDecode(response.body);
//           AppStorage.write(AppStrings.accessToken, parsedJson["access_token"]);
//           AppStorage.write(
//             AppStrings.refreshToken,
//             parsedJson["refresh_token"],
//           );
//           profileController.getUserinfo();
//           feedbackController.fetchFeedbackSummary();
//
//           // Navigate to home
//           Get.offAllNamed(RoutesName.feedback);
//         } else {
//           Get.snackbar("Something Went Wrong", "Try again later");
//         }
//       }
//     } catch (e) {
//       Get.snackbar("Something went wrong", e.toString());
//     }
//   }
//
//   /// -------------------- APPLE LOGIN --------------------
//   Future<void> appleLogin() async {
//     // todo: implement later
//   }
//
//   /// -------------------- LOGOUT --------------------
//   Future<void> logout() async {
//     await _googleSignIn.signOut();
//     AppStorage.clear();
//     Get.offAllNamed(RoutesName.login);
//   }
// }
