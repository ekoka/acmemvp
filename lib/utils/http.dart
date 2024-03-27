import 'package:http/http.dart' as http;
import 'dart:convert';

class HTTPException implements Exception {
    late int statusCode;
    String error = ''; 
    
    HTTPException.fromResponse(JsonResponse resp){
        if (resp.statusCode >= 400) {
            statusCode = resp.statusCode;
        }
        final err = resp.data?['error'];
        if (err != null) {
        }
        error = err==null ? '' : err;
    }

    String toString () {
        return error;
    }
}

class JsonResponse {
    late int statusCode;
    Map<String, dynamic>? data;
    
    JsonResponse(http.Response resp) {
        statusCode = resp.statusCode;
        data = json.decode(resp.body);
    }
    
    bool get hasError {
        return (statusCode >= 400 || data?['error'] != null);
    }

    static JsonResponse withException(http.Response resp){
        final rv = JsonResponse(resp);
        if (rv.hasError) {
            throw HTTPException.fromResponse(rv);
        }
        return rv;
    }
}

Future<JsonResponse> get(Uri url) async{
    final resp = await http.get(url);
    return JsonResponse.withException(resp);
}

Future<JsonResponse> post(Uri url, {String? body}) async{
    final resp = await http.post(url, body:body);
    return JsonResponse.withException(resp);
}

Future<JsonResponse?> patch(Uri url, {String? body}) async{
    final resp = await http.patch(url, body:body);
    return JsonResponse.withException(resp);
}

