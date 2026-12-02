import 'package:dio/dio.dart';
import 'package:fledge_flex/core/debug/agent_log.dart';
import 'package:fledge_flex/core/network/api_guard.dart';
import 'package:fledge_flex/core/result/result.dart';
import 'package:fledge_flex/features/characters/data/models/characters_page_dto.dart';

class CharactersRepository {
  const new(this._dio);

  final Dio _dio;

  /// `GET /character?page=N` (1-based).
  Future<Result<CharactersPageDto>> getCharacters(int page) async {
    appLog('[CharactersRepository.getCharacters] page=$page');
    final result = await guard(() async {
      final response = await _dio.get<Map<String, dynamic>>(
        '/character',
        queryParameters: {'page': page},
      );
      final data = response.data;
      if (data == null) throw const FormatException('Empty response body');
      return CharactersPageDto.fromJson(data);
    });
    appLog('[CharactersRepository.getCharacters] -> ${_outcome(result)}');
    return result;
  }
}

String _outcome(Result<Object?> result) => switch (result) {
  Success() => 'Success',
  Failure(:final failure) => '${failure.runtimeType}',
};
