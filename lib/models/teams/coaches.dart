import 'package:http/http.dart' as http;
import 'dart:convert';
Future<void> generateCoaches(String? teamId, [int number=2]) async {
    final coachUrl = 'https://acme-mvp-default-rtdb.firebaseio.com/acmemvp/coaches/$teamId';
    var client = http.Client();
    //['1', '2', '3'].map((_) =>
    //client.post(coachUrl, coachData) 
}
