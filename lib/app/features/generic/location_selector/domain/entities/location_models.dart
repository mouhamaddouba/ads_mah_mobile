import 'package:equatable/equatable.dart';

class LocationArea extends Equatable {
  final int id;
  final String name;
  final String? enabled;
  final String? createdAt;
  final String? updatedAt;
  final int? cityId;

  const LocationArea({
    required this.id,
    required this.name,
    this.enabled,
    this.createdAt,
    this.updatedAt,
    this.cityId,
  });

  factory LocationArea.fromJson(
    Map<String, dynamic> json,
  ) {
    return LocationArea(
      id: int.parse(json['id'].toString()),
      name: json['name'] as String,
      enabled: json['enabled']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      cityId: json['city_id'] != null ? int.tryParse(json['city_id'].toString()) : null,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'enabled': enabled,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'city_id': cityId,
      };

  @override
  List<Object?> get props => [
        id,
        name,
        cityId,
      ];
}

class LocationCity extends Equatable {
  final int id;
  final String name;
  final String? enabled;
  final String? createdAt;
  final String? updatedAt;
  final int? governorateId;
  final List<LocationArea> areas;

  const LocationCity({
    required this.id,
    required this.name,
    this.enabled,
    this.createdAt,
    this.updatedAt,
    this.governorateId,
    required this.areas,
  });

  factory LocationCity.fromJson(Map<String, dynamic> json) {
    return LocationCity(
      id: int.parse(json['id'].toString()),
      name: json['name'] as String,
      enabled: json['enabled']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      governorateId: json['governorate_id'] != null ? int.tryParse(json['governorate_id'].toString()) : null,
      areas: (json['areas'] as List<dynamic>?)?.map((e) => LocationArea.fromJson(e as Map<String, dynamic>)).toList() ?? [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'enabled': enabled,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'governorate_id': governorateId,
        'areas': areas.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [
        id,
        name,
        governorateId,
        areas,
      ];
}

class LocationGovernorate extends Equatable {
  final int id;
  final String name;
  final String? enabled;
  final String? createdAt;
  final String? updatedAt;
  final List<LocationCity> cities;

  const LocationGovernorate({
    required this.id,
    required this.name,
    this.enabled,
    this.createdAt,
    this.updatedAt,
    required this.cities,
  });

  factory LocationGovernorate.fromJson(Map<String, dynamic> json) {
    return LocationGovernorate(
      id: int.parse(json['id'].toString()),
      name: json['name'] as String,
      enabled: json['enabled']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      cities: (json['cities'] as List<dynamic>?)
              ?.map(
                (e) => LocationCity.fromJson(
                  e as Map<String, dynamic>,
                ),
              )
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'enabled': enabled,
        'created_at': createdAt,
        'updated_at': updatedAt,
        'cities': cities.map((e) => e.toJson()).toList(),
      };

  @override
  List<Object?> get props => [
        id,
        name,
        cities,
      ];
}

class LocationSelection extends Equatable {
  final LocationGovernorate? governorate;
  final LocationCity? city;
  final LocationArea? area;

  const LocationSelection({
    this.governorate,
    this.city,
    this.area,
  });

  String get fullAddress {
    final parts = [
      governorate?.name,
      city?.name,
      area?.name,
    ]
        .where(
          (e) => e != null && e.isNotEmpty,
        )
        .toList();

    return parts.join(
      ' - ',
    );
  }

  Map<String, dynamic> toJson() => {
        'governorate': governorate?.toJson(),
        'city': city?.toJson(),
        'area': area?.toJson(),
      };

  @override
  List<Object?> get props => [governorate, city, area];
}
