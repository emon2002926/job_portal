import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../core/widgets/app_bar/build_app_bar.dart';
import 'about_us.dart' as webview_flutter;


// GetX Controller
class AboutUs extends StatefulWidget {
  const AboutUs({Key? key}) : super(key: key);
  @override
  State<AboutUs> createState() => _AboutUsState();
}
class _AboutUsState extends State<AboutUs> {
  late WebViewController controller;
  @override
  void initState() {
    super.initState();

    controller = WebViewController()
    // Enable JavaScript
      ..setJavaScriptMode(JavaScriptMode.unrestricted)

    // Set background color
      ..setBackgroundColor(Colors.white)

    // Enable debugging (for development)
      ..enableZoom(true)

    // Set user agent
      ..setUserAgent('Your Custom User Agent')

    // Handle navigation
      ..setNavigationDelegate(
        NavigationDelegate(
          // Loading state
          onPageStarted: (String url) {
            print('Page started loading: $url');
          },
          onPageFinished: (String url) {
            print('Page finished loading: $url');
          },
          onProgress: (int progress) {
            print('Loading progress: $progress%');
          },

          // Handle navigation requests
          onNavigationRequest: (NavigationRequest request) {
            // Block certain URLs or handle external links
            if (request.url.startsWith('https://boltscootersllc.com/about-us/')) {
              return NavigationDecision.prevent;
            }
            return NavigationDecision.navigate;
          },

          // Handle errors
          onWebResourceError: (WebResourceError error) {
            print('Error: ${error.description}');
          },
        ),
      )

    // Load the URL
      ..loadRequest(
        Uri.parse('https://boltscootersllc.com/about-us/'),
      );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar:BuildAppBar(
        title: 'boltscootersllc.com',
        titleColor: Colors.white,
        iconColor: Colors.black,
        backgroundColor: Color(0xFF353638),
        showBackButton: false,
        enableFrostEffect: false,
        fontWeight: FontWeight.normal,
        titleSize: 16,
      ),
      body: WebViewWidget(
        controller: controller,
      ),
    );
  }
}