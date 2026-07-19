import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../utils/helper/spin_loader.dart';
import '../../../utils/snackbar/snackbar_helper.dart';
import '../extension/translation_extension.dart';

class WebViewScreen extends StatefulWidget {
  final String paymentUrl;
  final String? title;

  const WebViewScreen({super.key, required this.paymentUrl, this.title});

  @override
  State<WebViewScreen> createState() => _WebViewScreenState();
}

class _WebViewScreenState extends State<WebViewScreen> {
  final WebViewController _controller = WebViewController();
  bool _isLoading = true;
  bool _redirectProcessed = false;

  @override
  void initState() {
    super.initState();

    _controller
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {
            if (!mounted) return;
            setState(() {
              _isLoading = true;
            });
          },
          onPageFinished: (String url) async {
            if (!mounted) return;
            setState(() {
              _isLoading = false;
            });

            if (_redirectProcessed) return;
            if (kDebugMode) {
              debugPrint("the url is $url");
            }
            if (url.contains('/success')) {
              await _handleSuccessResponse();
            } else if (url.contains('/cancel')) {
              await _handleCancelResponse();
            }
          },

          onWebResourceError: (error) {
            if (!mounted) return;
            setState(() {
              _isLoading = false;
            });
            if (kDebugMode) {
              debugPrint('WebView error: ${error.description}');
            }
            ToastService.showError('WebView error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse(widget.paymentUrl));
  }

  @override
  void dispose() {
    _redirectProcessed = true;
    super.dispose();
  }

  Future<void> _handleSuccessResponse() async {
    try {
      final rawResult = await _controller.runJavaScriptReturningResult(
        "document.body.innerText",
      );

      final jsonResponse = normalizeJsResult(rawResult);

      if (kDebugMode) {
        debugPrint('Normalized Response: $jsonResponse');
      }

      if (jsonResponse.isEmpty) {
        throw Exception('Empty response from server');
      }

      final decoded = jsonDecode(jsonResponse);

      if (_redirectProcessed) return;
      _redirectProcessed = true;

      final bool isSuccess =
          decoded['status'] == true ||
          decoded['status'] == 'true' ||
          decoded['success'] == true;

      if (isSuccess) {
        Get.back(
          result: {
            'status': true,
            'data': decoded,
            'message': decoded['message'] ?? 'webview.paymentSuccess'.trns(),
          },
        );

        ToastService.showSuccess(
          decoded['message']?.toString() ?? 'webview.paymentSuccess'.trns(),
        );
      } else {
        Get.back(
          result: {
            'status': false,
            'message': decoded['message'] ?? 'webview.paymentFailed'.trns(),
          },
        );

        ToastService.showError(
          decoded['message']?.toString() ?? 'webview.paymentFailed'.trns(),
        );
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('Error parsing success response: $e');
        debugPrint(stackTrace.toString());
      }

      if (!_redirectProcessed) {
        _redirectProcessed = true;
        Get.back(
          result: {'status': false, 'message': 'webview.paymentError'.trns()},
        );
        ToastService.showError('webview.paymentError'.trns());
      }
    }
  }

  Future<void> _handleCancelResponse() async {
    try {
      final rawResult = await _controller.runJavaScriptReturningResult(
        "document.body.innerText",
      );

      final jsonResponse = normalizeJsResult(rawResult);

      if (kDebugMode) {
        debugPrint('Normalized Cancel Response: $jsonResponse');
      }

      if (jsonResponse.isEmpty) {
        throw Exception('Empty response from server');
      }

      final decoded = jsonDecode(jsonResponse);

      if (_redirectProcessed) return;
      _redirectProcessed = true;

      // Normalize possible backend variations
      final status = decoded['status'];
      final success = decoded['success'];

      final bool isCancelled =
          status == false ||
          status == 'false' ||
          success == false ||
          success == 'failed' ||
          success == 'false';

      if (isCancelled) {
        Get.back(
          result: {
            'status': false,
            'message': decoded['message'] ?? 'webview.paymentCancel'.trns(),
          },
        );

        ToastService.showError(
          decoded['message']?.toString() ?? 'webview.paymentCancel'.trns(),
        );
      }
    } catch (e, stackTrace) {
      if (kDebugMode) {
        debugPrint('Error parsing cancel response: $e');
        debugPrint(stackTrace.toString());
      }

      if (!_redirectProcessed) {
        _redirectProcessed = true;

        Get.back(
          result: {
            'status': false,
            'message': 'webview.paymentCancelUser'.trns(),
          },
        );

        ToastService.showError('webview.paymentCancel'.trns());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) {
          if (!_redirectProcessed) {
            _redirectProcessed = true;
            Get.back(
              result: {
                'status': false,
                'message': 'webview.paymentCancelUser'.trns(),
              },
            );
            if (widget.title == null) {
              ToastService.showError('webview.paymentCancel'.trns());
            }
          }
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title ?? 'webview.title'.trns()),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: widget.title != null
                ? () => Get.back()
                : () {
                    if (!_redirectProcessed) {
                      _redirectProcessed = true;
                      Get.back(
                        result: {
                          'status': false,
                          'message': 'webview.paymentCancelUser'.trns(),
                        },
                      );
                      ToastService.showError('webview.paymentCancel'.trns());
                    }
                  },
          ),
        ),
        body: Stack(
          children: [
            WebViewWidget(controller: _controller),
            if (_isLoading) SpinLoader.loader(),
          ],
        ),
      ),
    );
  }
}

String normalizeJsResult(dynamic result) {
  var text = result.toString().trim();

  // Remove surrounding quotes
  if (text.startsWith('"') && text.endsWith('"')) {
    text = text.substring(1, text.length - 1);
  }

  // Unescape characters
  text = text
      .replaceAll(r'\n', '')
      .replaceAll(r'\"', '"')
      .replaceAll(r'\\/', '/');

  return text.trim();
}
