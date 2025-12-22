import 'package:flutter/material.dart';

class Loader extends StatelessWidget {
  final bool isLoading;

  const Loader({super.key, required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return isLoading ? Align(
      alignment: FractionalOffset.bottomCenter,
      child: SizedBox(
        width: 70.0,
        height: 70.0,
        child: Padding(
          padding: const EdgeInsets.all(5.0),
          child: Center(child: const CircularProgressIndicator()),
        ),
      ),
    )
        : const SizedBox();
  }
}
