import 'dart:async';

import 'package:fledge_flex/core/di/injection.dart';
import 'package:fledge_flex/features/characters/cubit/character_detail_cubit.dart';
import 'package:fledge_flex/features/characters/view/character_detail_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CharacterDetailPage extends StatelessWidget {
  const new({required this.id, super.key});

  /// Nested under `CharactersPage.path`, so the full path is
  /// `/characters/:id` and back from a deep link lands on the grid.
  static const path = 'characters/:id';

  /// The full location to push for [id].
  static String location(int id) => '/characters/$id';

  final int id;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = CharacterDetailCubit(getIt());
        unawaited(cubit.load(id));
        return cubit;
      },
      child: CharacterDetailView(id: id),
    );
  }
}
