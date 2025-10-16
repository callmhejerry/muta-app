import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PaystackWebview extends StatefulWidget {
  final String authorizationUrl;
  final Function(bool) onComplete;

  const PaystackWebview({
    super.key,
    required this.authorizationUrl,
    required this.onComplete,
  });

  @override
  State<PaystackWebview> createState() => _PaystackWebviewState();
}

class _PaystackWebviewState extends State<PaystackWebview> {
  late final WebViewController controller;
  double progress = 0.0;

  @override
  void initState() {
    super.initState();
    controller =
        WebViewController()
          ..setJavaScriptMode(JavaScriptMode.unrestricted)
          ..setNavigationDelegate(
            NavigationDelegate(
              onProgress: (int progress) {
                this.progress = progress / 100;
              },
              onPageStarted: (String url) {},
              onPageFinished: (String url) {},
              onHttpError: (HttpResponseError error) {},
              onUrlChange: (change) {
                debugPrint(change.url);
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
      appBar: AppBar(title: const Text('Unlock MutaFit Premium')),
      body: Column(
        children: [
          LinearProgressIndicator(),
          Expanded(child: WebViewWidget(controller: controller)),
        ],
      ),
    );
  }
}
