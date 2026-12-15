import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import 'fade_circle_loading_indicator.dart';

/// Infinite-scroll wrapper. [onLoading] receives the next page number and
/// returns `false` when there is no more data.
class AppPaginationWidget extends StatefulWidget {
  const AppPaginationWidget({
    super.key,
    required this.child,
    required this.onLoading,
    this.enableLoadingOnScrollStart = false,
    this.enablePullDown = false,
    this.onRefresh,
  });

  final Widget child;
  final Future<bool> Function(int page) onLoading;
  final Future<bool> Function()? onRefresh;
  final bool enableLoadingOnScrollStart;
  final bool enablePullDown;

  @override
  State<AppPaginationWidget> createState() => _AppPaginationWidgetState();
}

class _AppPaginationWidgetState extends State<AppPaginationWidget> {
  final RefreshController _refreshController = RefreshController();

  int _page = 1;

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  Future<void> _onLoading() async {
    _page++;
    final hasMore = await widget.onLoading(_page);
    if (!mounted) return;
    if (hasMore) {
      _refreshController.loadComplete();
    } else {
      _refreshController.loadNoData();
    }
  }

  Future<void> _onRefresh() async {
    final onRefresh = widget.onRefresh;
    final refreshed = onRefresh != null && await onRefresh();
    if (!mounted) return;
    if (refreshed) {
      _refreshController.refreshCompleted();
    } else {
      _refreshController.refreshFailed();
    }
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollStartNotification>(
      onNotification: widget.enableLoadingOnScrollStart
          ? (notification) {
              if (notification.metrics.axisDirection == AxisDirection.down) {
                _onLoading();
                return true;
              }
              return false;
            }
          : null,
      child: SmartRefresher(
        enablePullDown: widget.enablePullDown,
        enablePullUp: true,
        footer: CustomFooter(
          builder: (context, mode) {
            if (mode == LoadStatus.loading || mode == LoadStatus.canLoading) {
              return const Padding(
                padding: EdgeInsets.symmetric(vertical: 8),
                child: FadeCircleLoadingIndicator(),
              );
            }
            return const SizedBox.shrink();
          },
        ),
        controller: _refreshController,
        onLoading: widget.enableLoadingOnScrollStart ? null : _onLoading,
        onRefresh: widget.enablePullDown ? _onRefresh : null,
        primary: false,
        child: widget.child,
      ),
    );
  }
}
