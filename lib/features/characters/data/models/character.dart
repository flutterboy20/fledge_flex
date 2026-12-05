import 'package:freezed_annotation/freezed_annotation.dart';

part 'character.freezed.dart';
part 'character.g.dart';

/// The API sends `"Alive"`, `"Dead"` and `"unknown"`; anything else parses
/// to [unknown].
enum CharacterStatus {
  @JsonValue('Alive')
  alive,
  @JsonValue('Dead')
  dead,
  @JsonValue('unknown')
  unknown,
}

@freezed
abstract class Character with _$Character {
  const factory({
    required int id,
    required String name,
    @JsonKey(unknownEnumValue: CharacterStatus.unknown)
    required CharacterStatus status,
    required String species,
    required String gender,
    required CharacterPlace origin,

    /// Last known location.
    required CharacterPlace location,
    required String image,
  }) = _Character;

  factory fromJson(Map<String, dynamic> json) => _$CharacterFromJson(json);
}

/// `origin` / `location` of a character: only the name is used.
@freezed
abstract class CharacterPlace with _$CharacterPlace {
  const factory({required String name}) = _CharacterPlace;

  factory fromJson(Map<String, dynamic> json) => _$CharacterPlaceFromJson(json);
}
