// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class Voiture {
  int? id;
  String? type;
  String? marque;
  String? modele;
  int? annee;
  String? motorisation;
  String? transmission;
  String? rouesMotrices;
  int? puissanceCh;
  String? couleur;
  int? portes;
  int? places;
  int? prixEur;
  String? photo;
  Voiture({
    this.id,
    this.type,
    this.marque,
    this.modele,
    this.annee,
    this.motorisation,
    this.transmission,
    this.rouesMotrices,
    this.puissanceCh,
    this.couleur,
    this.portes,
    this.places,
    this.prixEur,
    this.photo,
  });

  Voiture copyWith({
    int? id,
    String? type,
    String? marque,
    String? modele,
    int? annee,
    String? motorisation,
    String? transmission,
    String? rouesMotrices,
    int? puissanceCh,
    String? couleur,
    int? portes,
    int? places,
    int? prixEur,
    String? photo,
  }) {
    return Voiture(
      id: id ?? this.id,
      type: type ?? this.type,
      marque: marque ?? this.marque,
      modele: modele ?? this.modele,
      annee: annee ?? this.annee,
      motorisation: motorisation ?? this.motorisation,
      transmission: transmission ?? this.transmission,
      rouesMotrices: rouesMotrices ?? this.rouesMotrices,
      puissanceCh: puissanceCh ?? this.puissanceCh,
      couleur: couleur ?? this.couleur,
      portes: portes ?? this.portes,
      places: places ?? this.places,
      prixEur: prixEur ?? this.prixEur,
      photo: photo ?? this.photo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'type': type,
      'marque': marque,
      'modele': modele,
      'annee': annee,
      'motorisation': motorisation,
      'transmission': transmission,
      'rouesMotrices': rouesMotrices,
      'puissanceCh': puissanceCh,
      'couleur': couleur,
      'portes': portes,
      'places': places,
      'prixEur': prixEur,
      'photo': photo,
    };
  }

  factory Voiture.fromMap(Map<String, dynamic> map) {
    return Voiture(
      id: map['id'] != null ? map['id'] as int : null,
      type: map['type'] != null ? map['type'] as String : null,
      marque: map['marque'] != null ? map['marque'] as String : null,
      modele: map['modele'] != null ? map['modele'] as String : null,
      annee: map['annee'] != null ? map['annee'] as int : null,
      motorisation:
          map['motorisation'] != null ? map['motorisation'] as String : null,
      transmission:
          map['transmission'] != null ? map['transmission'] as String : null,
      rouesMotrices:
          map['rouesMotrices'] != null ? map['rouesMotrices'] as String : null,
      puissanceCh:
          map['puissanceCh'] != null ? map['puissanceCh'] as int : null,
      couleur: map['couleur'] != null ? map['couleur'] as String : null,
      portes: map['portes'] != null ? map['portes'] as int : null,
      places: map['places'] != null ? map['places'] as int : null,
      prixEur: map['prixEur'] != null ? map['prixEur'] as int : null,
      photo: map['photo'] != null ? map['photo'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Voiture.fromJson(String source) =>
      Voiture.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'Voiture(id: $id, type: $type, marque: $marque, modele: $modele, annee: $annee, motorisation: $motorisation, transmission: $transmission, rouesMotrices: $rouesMotrices, puissanceCh: $puissanceCh, couleur: $couleur, portes: $portes, places: $places, prixEur: $prixEur, photo: $photo)';
  }

  @override
  bool operator ==(covariant Voiture other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.type == type &&
        other.marque == marque &&
        other.modele == modele &&
        other.annee == annee &&
        other.motorisation == motorisation &&
        other.transmission == transmission &&
        other.rouesMotrices == rouesMotrices &&
        other.puissanceCh == puissanceCh &&
        other.couleur == couleur &&
        other.portes == portes &&
        other.places == places &&
        other.prixEur == prixEur &&
        other.photo == photo;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        type.hashCode ^
        marque.hashCode ^
        modele.hashCode ^
        annee.hashCode ^
        motorisation.hashCode ^
        transmission.hashCode ^
        rouesMotrices.hashCode ^
        puissanceCh.hashCode ^
        couleur.hashCode ^
        portes.hashCode ^
        places.hashCode ^
        prixEur.hashCode ^
        photo.hashCode;
  }
}
