import 'package:flutter/material.dart';
import 'package:sjdvs/widgets/custom_safe_area.dart';
import 'package:pull_to_refresh_notification/pull_to_refresh_notification.dart';

double get maxDragOffset => 100;
double hideHeight = maxDragOffset / 2.3;
double refreshHeight = maxDragOffset / 1.5;

class PullToRefreshHeader extends StatelessWidget {
  const PullToRefreshHeader(
    this.info, {
    this.lastRefreshTime,
    super.key,
    this.color,
  });

  final PullToRefreshScrollNotificationInfo? info;
  final DateTime? lastRefreshTime;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final PullToRefreshScrollNotificationInfo? _info = info;
    if (_info == null) {
      return Container();
    }
    // String text = '';
    // if (_info.mode == RefreshIndicatorMode.armed) {
    //   text = 'Release to refresh';
    // } else if (_info.mode == RefreshIndicatorMode.refresh ||
    //     _info.mode == RefreshIndicatorMode.snap) {
    //   text = 'Loading...';
    // } else if (_info.mode == RefreshIndicatorMode.done) {
    //   text = 'Refresh completed.';
    // } else if (_info.mode == RefreshIndicatorMode.drag) {
    //   text = 'Pull to refresh';
    // } else if (_info.mode == RefreshIndicatorMode.canceled) {
    //   text = 'Cancel refresh';
    // }

    // final TextStyle ts = const TextStyle(
    //   color: Colors.grey,
    // ).copyWith(fontSize: 14);

    final double dragOffset = info?.dragOffset ?? 0.0;

    // final DateTime time = lastRefreshTime ?? DateTime.now();
    final double top = -hideHeight + dragOffset;
    return Container(
      height: dragOffset,
      color: color ?? Colors.transparent,
      child: Stack(
        children: <Widget>[
          Positioned(
            left: 0.0,
            right: 0.0,
            top: top,
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                if (_info.mode == PullToRefreshIndicatorMode.canceled ||
                    _info.mode == PullToRefreshIndicatorMode.done)
                  const Icon(
                    Icons.arrow_upward_rounded,
                    color: Colors.grey,
                  ),
                if (_info.mode == PullToRefreshIndicatorMode.armed ||
                    _info.mode == PullToRefreshIndicatorMode.drag)
                  const Icon(
                    Icons.arrow_downward_rounded,
                    color: Colors.grey,
                  ),
                if (_info.mode == PullToRefreshIndicatorMode.refresh ||
                    _info.mode == PullToRefreshIndicatorMode.snap)
                  const CircularProgressIndicator.adaptive(),
                // addVerticalSpace(Dimensions.height5 * 2),
                // const Divider(
                //   height: 1,
                //   color: Colors.grey,
                // )
              ],
            ),
          )
        ],
      ),
    );
  }
}
