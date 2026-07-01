import 'dart:convert';

class Voiture {
  final int? id;
  final String? type;
  final String? marque;
  final String? modele;
  final int? annee;
  final String? motorisation;
  final String? transmission;
  final String? rouesMotrices;
  final int? puissanceCh;
  final String? couleur;
  final int? portes;
  final int? places;
  final int? prixEur;
  final String? photo;

  const Voiture({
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
      'roues_motrices': rouesMotrices,
      'puissance_ch': puissanceCh,
      'couleur': couleur,
      'portes': portes,
      'places': places,
      'prix_eur': prixEur,
      'photo': photo,
    };
  }

  factory Voiture.fromMap(Map<String, dynamic> map) {
    return Voiture(
      id: map['id'] as int?,
      type: map['type'] as String?,
      marque: map['marque'] as String?,
      modele: map['modele'] as String?,
      annee: map['annee'] as int?,
      motorisation: map['motorisation'] as String?,
      transmission: map['transmission'] as String?,
      rouesMotrices: map['roues_motrices'] as String?,
      puissanceCh: map['puissance_ch'] as int?,
      couleur: map['couleur'] as String?,
      portes: map['portes'] as int?,
      places: map['places'] as int?,
      prixEur: map['prix_eur'] as int?,
      photo: map['photo'] as String?,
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
