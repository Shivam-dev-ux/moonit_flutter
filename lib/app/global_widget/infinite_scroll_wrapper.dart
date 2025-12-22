import "package:flutter/material.dart";

class InfiniteScrollWrapper extends StatefulWidget {
  final Function()? fetchNextPageData;
  final Widget child;

  const InfiniteScrollWrapper({
    super.key,
    required this.fetchNextPageData,
    required this.child,
  });

  @override
  _InfiniteScrollWrapperState createState() => _InfiniteScrollWrapperState();
}

class _InfiniteScrollWrapperState extends State<InfiniteScrollWrapper> {
  @override
  void initState() {
    super.initState();
    if (widget.fetchNextPageData != null) {
      widget.fetchNextPageData!();
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
