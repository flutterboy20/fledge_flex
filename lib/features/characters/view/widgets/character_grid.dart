import 'package:fledge_flex/core/result/app_failure.dart';
import 'package:fledge_flex/core/widgets/failure_message.dart';
import 'package:fledge_flex/features/characters/data/models/character.dart';
import 'package:fledge_flex/features/characters/view/widgets/character_card.dart';
import 'package:fledge_flex/l10n/l10n.dart';
import 'package:material_ui/material_ui.dart';

/// Two-column grid of [CharacterCard]s that asks for the next page near the
/// bottom ([onLoadMore]) and shows a loader or an inline retry under it.
class CharacterGrid extends StatelessWidget {
  const new({
    required this.items,
    required this.onLoadMore,
    this.hasMore = false,
    this.isLoadingMore = false,
    this.loadMoreFailure,
    super.key,
  });

  final List<Character> items;
  final bool hasMore;
  final bool isLoadingMore;
  final AppFailure? loadMoreFailure;
  final VoidCallback onLoadMore;

  /// How close to the end (in pixels) the next page starts loading.
  static const _loadMoreExtent = 600.0;

  bool _onScroll(ScrollNotification notification) {
    // A failed page waits for the inline retry instead of retrying on scroll.
    final canLoad = hasMore && !isLoadingMore && loadMoreFailure == null;
    if (canLoad && notification.metrics.extentAfter < _loadMoreExtent) {
      onLoadMore();
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    // Explicit padding drops the system insets; add them back so the last
    // row isn't under the nav bar (edge-to-edge).
    final insets = MediaQuery.paddingOf(context);
    return NotificationListener<ScrollNotification>(
      onNotification: _onScroll,
      child: CustomScrollView(
        key: const Key('character_grid'),
        // Pull to refresh works even when the items don't fill the screen.
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: EdgeInsets.fromLTRB(
              12 + insets.left,
              12 + insets.top,
              12 + insets.right,
              12,
            ),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                // Image takes what the text leaves, so large text never
                // overflows.
                childAspectRatio: 0.75,
              ),
              itemCount: items.length,
              itemBuilder: (context, index) =>
                  CharacterCard(character: items[index]),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.only(bottom: 12 + insets.bottom),
            sliver: SliverToBoxAdapter(
              child: _LoadMoreFooter(
                isLoading: isLoadingMore,
                failure: loadMoreFailure,
                onRetry: onLoadMore,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Under the grid: a small loader while the next page loads, or the failure
/// and an inline retry when it failed. Empty otherwise.
class _LoadMoreFooter extends StatelessWidget {
  const new({
    required this.isLoading,
    required this.failure,
    required this.onRetry,
  });

  final bool isLoading;
  final AppFailure? failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: SizedBox.square(
            dimension: 24,
            child: CircularProgressIndicator(
              key: Key('load_more_loader'),
              strokeWidth: 3,
            ),
          ),
        ),
      );
    }
    final failure = this.failure;
    if (failure == null) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: [
          Text(
            failure.localized(context.l10n),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            key: const Key('load_more_retry'),
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: Text(context.l10n.retry),
          ),
        ],
      ),
    );
  }
}
