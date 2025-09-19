import 'dart:io';
import 'package:auto_moto/data/http.interceptor.dart';
import 'package:auto_moto/domain/user.model.dart';
import 'package:auto_moto/domain/voiture.model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:jwt_decoder/jwt_decoder.dart';

class APIRepository {
  final storage = GetStorage();
  final dio = Dio(
    BaseOptions(
      baseUrl: "http://172.20.10.2:3000",
      contentType: "application/json",
      responseType: ResponseType.json,
    ),
  );
  APIRepository() {
    dio.interceptors.add(AuthInterceptor(dio: dio, storage: storage));
  }
  Future<AuthUser> login(String email, String password) async {
    var body = {"email": email, "password": password};
    try {
      final response = await dio.post("/login", data: body);
      switch (response.statusCode) {
        case 200:
          var json = response.data;
          String accessToken = json['accessToken'];
          final decodedToken = JwtDecoder.decode(accessToken);
          AuthUser user = AuthUser(
            isAuthenticated: true,
            email: email,
            accessToken: accessToken,
            roles: ["USER", "ADMIN"],
          );
          return user;

        default:
          throw Exception("Error ${response.statusCode}");
      }
    } on SocketException catch (ex) {
      print("______............ d");
      rethrow;
    }
  }

  Future<List<Voiture>> getAllVoitures() async {
    try {
      final response = await dio.get("/vehicules");
      switch (response.statusCode) {
        case 200:
          var json = response.data;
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

final apiRepositoryProvider = Provider((ref) {
  return APIRepository();
});
