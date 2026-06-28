
import 'package:dio/dio.dart';

import 'package:sjdvs/utils/constents.dart';

class API {
  final _dio = Dio();

  API() {
    _dio.options.baseUrl = Constants.baseUrl;
  
    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) {
        // Check if the request is a GET request
        if (options.method == 'GET') {
          // Check if any query parameters are already present
          if (options.queryParameters.isNotEmpty) {
            // Add lang=en to existing query parameters
            options.queryParameters['lang'] = '${Constants.box.read("selectedLanguage")=="hi"?"56":"33"}';
          } else {
            // Append ?lang=en to the URL
            options.queryParameters = {'lang': '${Constants.box.read("selectedLanguage")=="hi"?"56":"33"}'};
          }
        }
        return handler.next(options);
      },
    ));
  }

  Dio get getDio => _dio;
}
