import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:native_dio_adapter/native_dio_adapter.dart';

class TestHttpRequestCancellation extends StatefulWidget {
  const TestHttpRequestCancellation({super.key});

  @override
  State<TestHttpRequestCancellation> createState() =>
      _TestHttpRequestCancellationState();
}

class _TestHttpRequestCancellationState
    extends State<TestHttpRequestCancellation> {
  late final dio = createDioClient();
  var cancelToken = CancelToken();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        children: [
          ElevatedButton(
            onPressed: testHttpCall,
            child: Text('Test HTTP call'),
          ),
          ElevatedButton(
            onPressed: cancelHttpCall,
            child: Text('Cancel HTTP call'),
          ),
        ],
      ),
    );
  }

  void testHttpCall() async {
    cancelToken.cancel();
    cancelToken = CancelToken();
    try {
      await dio.get(
        '/test/request-cancellation',
        options: Options(
          headers: {
            'X-App-Platform': Platform.isIOS
                ? 'IOS'
                : Platform.isAndroid
                ? 'Android'
                : null,
          },
        ),
        cancelToken: cancelToken,
      );
    } catch (ex, stack) {
      debugPrint(ex.toString());
      debugPrint(stack.toString());
    }
  }

  void cancelHttpCall() async {
    cancelToken.cancel();
  }

  Dio createDioClient() {
    final dio = Dio(BaseOptions(baseUrl: 'http://172.17.8.130:5292'));
    dio.httpClientAdapter = NativeAdapter();
    return dio;
  }
}
