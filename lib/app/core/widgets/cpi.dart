import 'package:flutter/material.dart';


class CPI extends StatelessWidget {
  final bool isLoading;

  const CPI({super.key, this.isLoading = true});

  @override
  Widget build(BuildContext context) {
    if (!isLoading) return const SizedBox.shrink();

    return Stack(
      children: [
        Positioned.fill(
          child: Opacity(
            opacity: 0.5,
            child: const ModalBarrier(
              dismissible: false,
              color: Colors.white,
            ),
          ),
        ),
        const Center(
          child: SizedBox(
            width: 30,
            height: 30,
            child: CircularProgressIndicator(
              backgroundColor: Colors.blue,
              strokeWidth: 2.5,
              valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
            ),
          ),
        ),
      ],
    );
  }
}
