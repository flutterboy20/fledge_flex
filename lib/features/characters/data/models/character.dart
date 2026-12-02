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
    required String image,
  }) = _Character;

  factory fromJson(Map<String, dynamic> json) => _$CharacterFromJson(json);
}
