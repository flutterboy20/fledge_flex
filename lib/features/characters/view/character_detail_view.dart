import 'package:fledge_flex/core/widgets/error_view.dart';
import 'package:fledge_flex/features/characters/cubit/character_detail_cubit.dart';
import 'package:fledge_flex/features/characters/view/widgets/character_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CharacterDetailView extends StatelessWidget {
  const new({required this.id, super.key});

  /// For Retry.
  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: const Key('detail_screen'),
      appBar: AppBar(
        title: BlocSelector<CharacterDetailCubit, CharacterDetailState, String>(
          selector: (state) => switch (state) {
            CharacterDetailLoaded(:final character) => character.name,
            _ => '',
          },
          builder: (context, name) => Text(name),
        ),
      ),
      body: BlocBuilder<CharacterDetailCubit, CharacterDetailState>(
        builder: (context, state) => switch (state) {
          CharacterDetailLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          CharacterDetailFailure(:final failure) => ErrorView(
            failure: failure,
            onRetry: () => context.read<CharacterDetailCubit>().load(id),
          ),
          CharacterDetailLoaded(:final character) => CharacterDetails(
            character: character,
          ),
        },
      ),
    );
  }
}
