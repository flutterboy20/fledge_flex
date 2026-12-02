// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'characters_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CharactersPageDto _$CharactersPageDtoFromJson(Map<String, dynamic> json) =>
    _CharactersPageDto(
      info: PageInfo.fromJson(json['info'] as Map<String, dynamic>),
      results: (json['results'] as List<dynamic>)
          .map((e) => Character.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CharactersPageDtoToJson(_CharactersPageDto instance) =>
    <String, dynamic>{'info': instance.info, 'results': instance.results};

_PageInfo _$PageInfoFromJson(Map<String, dynamic> json) =>
    _PageInfo(next: json['next'] as String?);

Map<String, dynamic> _$PageInfoToJson(_PageInfo instance) => <String, dynamic>{
  'next': instance.next,
};
