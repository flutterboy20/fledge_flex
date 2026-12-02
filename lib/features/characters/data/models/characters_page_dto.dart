import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'characters_page_dto.freezed.dart';
part 'characters_page_dto.g.dart';

/// One page of `GET /character`.
@freezed
abstract class CharactersPageDto with _$CharactersPageDto {
  const factory({required PageInfo info, required List<Character> results}) =
      _CharactersPageDto;

  factory fromJson(Map<String, dynamic> json) =>
      _$CharactersPageDtoFromJson(json);
}

/// Paging info. [next] is null on the last page.
@freezed
abstract class PageInfo with _$PageInfo {
  const factory({String? next}) = _PageInfo;

  factory fromJson(Map<String, dynamic> json) => _$PageInfoFromJson(json);
}
