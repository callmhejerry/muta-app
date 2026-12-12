import 'package:flutter/material.dart';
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
  bool _finished = false;

  @override
  void dispose() {
    progress.dispose();
    super.dispose();
  }

  /// Paystack's "Cancel payment" (also on the Pay-with-Transfer page) goes
  /// to standard.paystack.co/close. Nothing handled that URL, so the button
  /// appeared to do nothing.
  static bool _isCancelUrl(String url) => url == "https://muta.fit/cancel";

  /// Our callback (muta.fit …?reference=…) after a successful payment.
  static bool _isCallbackUrl(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return false;
    if (uri.host.contains('paystack')) return false;
    // `trxref` is the parameter Paystack adds to the callback URL; plain
    // `reference` is not used because bank 3-D Secure pages may carry one.
    return url.contains('muta') || uri.queryParameters.containsKey('trxref');
  }

  void _finish(bool success) {
    if (_finished || !mounted) return;
    _finished = true;
    Navigator.of(context).pop();
    widget.onComplete(success);
  }

  /// Returns true when the URL ended the payment flow.
  bool _handleUrl(String? url) {
    if (url == null) return false;
    if (_isCancelUrl(url)) {
      _finish(false);
      return true;
    }
    if (_isCallbackUrl(url)) {
      _finish(true);
      return true;
    }
    return false;
  }

  Future<void> _confirmClose() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel payment?'),
        content: const Text('Your payment has not been completed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Continue paying'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Cancel payment'),
          ),
        ],
      ),
    );
    if (leave == true) _finish(false);
  }

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (mounted) {
              this.progress.value = progress / 100;
            }
          },
          onPageStarted: (String url) => _handleUrl(url),
          onPageFinished: (String url) {},
          onHttpError: (HttpResponseError error) {},
          onUrlChange: (change) => _handleUrl(change.url),
          onWebResourceError: (WebResourceError error) {},
          onNavigationRequest: (NavigationRequest request) {
            print(request.url);
            if (_handleUrl(request.url)) return NavigationDecision.prevent;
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
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmClose();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.appBarName),
          leading: IconButton(
            icon: const Icon(Icons.close),
            tooltip: 'Cancel payment',
            onPressed: _confirmClose,
          ),
        ),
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
      ),
    );
  }
}
