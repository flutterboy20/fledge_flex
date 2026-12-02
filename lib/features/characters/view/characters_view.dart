import 'package:fledge_flex/core/widgets/empty_view.dart';
import 'package:fledge_flex/core/widgets/error_view.dart';
import 'package:fledge_flex/core/widgets/failure_message.dart';
import 'package:fledge_flex/features/characters/cubit/characters_cubit.dart';
import 'package:fledge_flex/features/characters/view/widgets/character_grid.dart';
import 'package:fledge_flex/l10n/l10n.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class CharactersView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.charactersTitle)),
      body: BlocListener<CharactersCubit, CharactersState>(
        listenWhen: (previous, current) =>
            current is CharactersLoaded &&
            current.refreshFailure != null &&
            (previous is! CharactersLoaded ||
                previous.refreshFailure != current.refreshFailure),
        listener: (context, state) {
          if (state case CharactersLoaded(refreshFailure: final failure?)) {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(content: Text(failure.localized(context.l10n))),
              );
          }
        },
        child: BlocBuilder<CharactersCubit, CharactersState>(
          builder: (context, state) => switch (state) {
            CharactersLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            CharactersFailure(:final failure) => ErrorView(
              failure: failure,
              onRetry: () => context.read<CharactersCubit>().load(),
            ),
            CharactersLoaded(:final items) when items.isEmpty =>
              const EmptyView(),
            CharactersLoaded(
              :final items,
              :final nextPage,
              :final isLoadingMore,
              :final loadMoreFailure,
            ) =>
              RefreshIndicator(
                onRefresh: () => context.read<CharactersCubit>().refresh(),
                child: CharacterGrid(
                  items: items,
                  hasMore: nextPage != null,
                  isLoadingMore: isLoadingMore,
                  loadMoreFailure: loadMoreFailure,
                  onLoadMore: () => context.read<CharactersCubit>().loadMore(),
                ),
              ),
          },
        ),
      ),
    );
  }
}
