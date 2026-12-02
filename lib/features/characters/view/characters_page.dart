import 'dart:async';

import 'package:fledge_flex/core/di/injection.dart';
import 'package:fledge_flex/features/characters/cubit/characters_cubit.dart';
import 'package:fledge_flex/features/characters/view/characters_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CharactersPage extends StatelessWidget {
  const new({super.key});

  static const path = '/';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = CharactersCubit(getIt());
        unawaited(cubit.load());
        return cubit;
      },
      child: const CharactersView(),
    );
  }
}
