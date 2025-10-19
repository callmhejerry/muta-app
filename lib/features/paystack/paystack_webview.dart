import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaystackWebview extends StatefulWidget {
  final String authorizationUrl;
  final String appBarName;
  final Function(bool) onComplete;

  const PaystackWebview({
    super.key,
    this.appBarName = "",
    required this.authorizationUrl,
    required this.onComplete,
  });

  @override
  State<PaystackWebview> createState() => _PaystackWebviewState();
}

class _PaystackWebviewState extends State<PaystackWebview> {
  late final WebViewController controller;
  ValueNotifier<double> progress = ValueNotifier(0.0);

  @override
  void dispose() {
    progress.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                this.progress.value = progress / 100;
              },
              onPageStarted: (String url) {},
              onPageFinished: (String url) {},
              onHttpError: (HttpResponseError error) {},
              onUrlChange: (change) {
                if (change.url?.contains("muta") == true) {
                  context.pop();
                  widget.onComplete(true);
                }
              },
              onWebResourceError: (WebResourceError error) {},
              onNavigationRequest: (NavigationRequest request) {
                if (request.url.startsWith('https://www.youtube.com/')) {
                  return NavigationDecision.prevent;
                }
                return NavigationDecision.navigate;
              },
            ),
          )
          ..loadRequest(Uri.parse(widget.authorizationUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.appBarName)),
      body: Column(
        children: [
          ValueListenableBuilder(
            valueListenable: progress,
            builder: (context, value, child) {
              return LinearProgressIndicator(
                color: AppColors.primaryColor,
                value: value,
              );
            },
          ),
          Expanded(child: WebViewWidget(controller: controller)),
        ],
      ),
    );
  }
}
