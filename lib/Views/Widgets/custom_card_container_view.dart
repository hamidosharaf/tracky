// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

class CustomCardContainer extends StatefulWidget {
  Widget child;
  CustomCardContainer({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  State<CustomCardContainer> createState() => _CustomCardContainerState();
}

class _CustomCardContainerState extends State<CustomCardContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width - 32,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.white.withOpacity(.6),
          boxShadow: [
            BoxShadow(
                blurRadius: 24,
                color: Colors.black.withOpacity(.10),
                blurStyle: BlurStyle.outer)
          ]),
      child: Padding(
        padding:  const EdgeInsets.all( 12),
        child: widget.child,
      ),
    );
  }
}
