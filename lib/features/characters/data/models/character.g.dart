// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'character.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Character _$CharacterFromJson(Map<String, dynamic> json) => _Character(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  status: $enumDecode(
    _$CharacterStatusEnumMap,
    json['status'],
    unknownValue: CharacterStatus.unknown,
  ),
  species: json['species'] as String,
  gender: json['gender'] as String,
  origin: CharacterPlace.fromJson(json['origin'] as Map<String, dynamic>),
  location: CharacterPlace.fromJson(json['location'] as Map<String, dynamic>),
  image: json['image'] as String,
);

Map<String, dynamic> _$CharacterToJson(_Character instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'status': _$CharacterStatusEnumMap[instance.status]!,
      'species': instance.species,
      'gender': instance.gender,
      'origin': instance.origin,
      'location': instance.location,
      'image': instance.image,
    };

const _$CharacterStatusEnumMap = {
  CharacterStatus.alive: 'Alive',
  CharacterStatus.dead: 'Dead',
  CharacterStatus.unknown: 'unknown',
};

_CharacterPlace _$CharacterPlaceFromJson(Map<String, dynamic> json) =>
    _CharacterPlace(name: json['name'] as String);

Map<String, dynamic> _$CharacterPlaceToJson(_CharacterPlace instance) =>
    <String, dynamic>{'name': instance.name};
