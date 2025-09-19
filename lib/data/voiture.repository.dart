import 'dart:convert';
import 'dart:io';
import 'package:auto_moto/domain/voiture.model.dart';
import 'package:http/http.dart' as http;

class VoitureRepository {
  Future<List<Voiture>> getAllVoitures() async {
    Uri uri = Uri.parse("http://localhost:3000/vehicules");
    var headers = {"Content-Type": "application/json"};
    try {
      http.Response response = await http.get(uri, headers: headers);
      switch (response.statusCode) {
        case 200:
          var json = jsonDecode(response.body);
          List<Voiture> voitures =
              (json as List).map((item) => Voiture.fromMap(item)).toList();
          return voitures;
        default:
          throw Exception("Error ${response.statusCode}");
      }
    } on SocketException catch (_) {
      rethrow;
    }
  }
}
