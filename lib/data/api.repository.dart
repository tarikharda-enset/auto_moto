import 'dart:io';
import 'package:auto_moto/data/http.interceptor.dart';
import 'package:auto_moto/domain/user.model.dart';
import 'package:auto_moto/domain/voiture.model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';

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

  // ============================================================
  // Méthode réelle (backend json-server)
  // ============================================================
  Future<AuthUser> _loginReal(String email, String password) async {
    var body = {"email": email, "password": password};
    try {
      final response = await dio.post("/login", data: body);
      switch (response.statusCode) {
        case 200:
          var json = response.data;
          String accessToken = json['accessToken'];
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
    } on SocketException catch (_) {
      rethrow;
    }
  }

  // ============================================================
  // Mock utilisée pendant le développement (backend non disponible)
  // ============================================================
  Future<AuthUser> _loginMock(String email, String password) async {
    await Future.delayed(const Duration(seconds: 1));
    return AuthUser(
      isAuthenticated: true,
      email: email,
      accessToken: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.mock_token',
      roles: ['USER', 'ADMIN'],
    );
  }

  Future<AuthUser> login(String email, String password) async {
    // Test avec mock — pas besoin du backend
    return await _loginMock(email, password);
    // Pour utiliser le vrai backend, commenter la ligne ci-dessus
    // et décommenter : return await _loginReal(email, password);
  }

  // ============================================================
  // Méthode réelle (backend json-server)
  // ============================================================
  Future<List<Voiture>> _getAllVoituresReal() async {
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

  // ============================================================
  // Mock utilisée pendant le développement (backend non disponible)
  // ============================================================
  Future<List<Voiture>> _getAllVoituresMock() async {
    await Future.delayed(const Duration(seconds: 1));
    return [
      Voiture(
        id: 1,
        type: 'Berline',
        marque: 'Renault',
        modele: 'Talisman',
        annee: 2020,
        motorisation: 'Diesel (Blue dCi 160)',
        transmission: 'Automatique (EDC)',
        rouesMotrices: 'FWD',
        puissanceCh: 160,
        couleur: 'Gris platine',
        portes: 4,
        places: 5,
        prixEur: 24000,
        photo: 'voitures/1.jpg',
      ),
      Voiture(
        id: 2,
        type: 'Berline',
        marque: 'Renault',
        modele: 'Mégane Berline',
        annee: 2021,
        motorisation: 'Essence (TCe 140)',
        transmission: 'Manuelle 6',
        rouesMotrices: 'FWD',
        puissanceCh: 140,
        couleur: 'Bleu iron',
        portes: 5,
        places: 5,
        prixEur: 19000,
        photo: 'voitures/2.jpg',
      ),
      Voiture(
        id: 3,
        type: 'Berline',
        marque: 'Renault',
        modele: 'Clio E-Tech',
        annee: 2023,
        motorisation: 'Hybride (E-Tech 145)',
        transmission: 'Automatique',
        rouesMotrices: 'FWD',
        puissanceCh: 145,
        couleur: 'Rouge flamme',
        portes: 5,
        places: 5,
        prixEur: 22000,
        photo: 'voitures/3.jpg',
      ),
      Voiture(
        id: 4,
        type: 'Berline',
        marque: 'Renault',
        modele: 'Fluence',
        annee: 2014,
        motorisation: 'Diesel (dCi 110)',
        transmission: 'Manuelle 6',
        rouesMotrices: 'FWD',
        puissanceCh: 110,
        couleur: 'Noir',
        portes: 4,
        places: 5,
        prixEur: 9000,
        photo: 'voitures/4.jpg',
      ),
      Voiture(
        id: 5,
        type: 'Berline',
        marque: 'Renault',
        modele: 'Mégane E-Tech Electric',
        annee: 2024,
        motorisation: 'Électrique (BEV)',
        transmission: 'Automatique',
        rouesMotrices: 'FWD',
        puissanceCh: 220,
        couleur: 'Blanc nacré',
        portes: 5,
        places: 5,
        prixEur: 38000,
        photo: 'voitures/5.jpg',
      ),
      Voiture(
        id: 6,
        type: 'Tout-terrain',
        marque: 'Renault',
        modele: 'Koleos',
        annee: 2022,
        motorisation: 'Diesel (Blue dCi 190)',
        transmission: 'Automatique (X-Tronic CVT)',
        rouesMotrices: '4x4',
        puissanceCh: 190,
        couleur: 'Noir étoilé',
        portes: 5,
        places: 5,
        prixEur: 36000,
        photo: 'voitures/6.jpg',
      ),
      Voiture(
        id: 7,
        type: 'Tout-terrain',
        marque: 'Renault',
        modele: 'Kadjar 4WD',
        annee: 2019,
        motorisation: 'Diesel (1.6 dCi 130)',
        transmission: 'Manuelle 6',
        rouesMotrices: '4x4',
        puissanceCh: 130,
        couleur: 'Gris titanium',
        portes: 5,
        places: 5,
        prixEur: 19000,
        photo: 'voitures/7.jpeg',
      ),
      Voiture(
        id: 8,
        type: 'Tout-terrain',
        marque: 'Renault',
        modele: 'Alaskan Double Cab',
        annee: 2020,
        motorisation: 'Diesel (2.3 dCi 190)',
        transmission: 'Automatique',
        rouesMotrices: '4x4',
        puissanceCh: 190,
        couleur: 'Argent',
        portes: 4,
        places: 5,
        prixEur: 30000,
        photo: 'voitures/8.jpg',
      ),
      Voiture(
        id: 9,
        type: 'Tout-terrain',
        marque: 'Renault',
        modele: 'Scénic RX4',
        annee: 2002,
        motorisation: 'Essence (2.0 16v)',
        transmission: 'Manuelle 5',
        rouesMotrices: '4x4',
        puissanceCh: 140,
        couleur: 'Vert',
        portes: 5,
        places: 5,
        prixEur: 3500,
        photo: 'voitures/9.jpg',
      ),
      Voiture(
        id: 10,
        type: 'Tout-terrain',
        marque: 'Renault',
        modele: 'Kaptur AWD',
        annee: 2021,
        motorisation: 'Essence (1.3 TCe 150)',
        transmission: 'Automatique',
        rouesMotrices: '4x4',
        puissanceCh: 150,
        couleur: 'Bleu',
        portes: 5,
        places: 5,
        prixEur: 18000,
        photo: 'voitures/10.jpg',
      ),
    ];
  }

  Future<List<Voiture>> getAllVoitures() async {
    // Test avec mock — pas besoin du backend
    return await _getAllVoituresMock();
    // Pour utiliser le vrai backend, commenter la ligne ci-dessus
    // et décommenter : return await _getAllVoituresReal();
  }
}

final apiRepositoryProvider = Provider((ref) {
  return APIRepository();
});
