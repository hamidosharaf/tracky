// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum DialogType { text, number, category }

class ShowDialogContent extends ConsumerStatefulWidget {
  String title;
  DialogType type;
  String hint;
  ShowDialogContent({
    Key? key,
    required this.title,
    required this.type,
    this.hint = '',
  }) : super(key: key);

  @override
  ConsumerState<ShowDialogContent> createState() => _ShowDialogContentState();
}

class _ShowDialogContentState extends ConsumerState<ShowDialogContent> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title,
          style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color.fromARGB(255, 41, 45, 50))),
      content: widget.type != DialogType.category
          ? TextField(
              maxLength: 100,
              keyboardType: widget.type == DialogType.text
                  ? TextInputType.text
                  : TextInputType.number,
              controller: _controller,
              autofocus: true,
              decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                    borderSide: const BorderSide(
                      width: .6,
                      color: Color.fromARGB(255, 41, 45, 50),
                    ),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                  hintText: widget.hint,
                  hintStyle: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color.fromARGB(255, 41, 45, 50))),
              style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Color.fromARGB(255, 41, 45, 50)))
          : null,
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: Text(
              "Cancel",
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 41, 45, 50)),
            ),
          ),
        ),
        Container(
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(16)),
              color: Color(0xFF00696c)),
          child: TextButton(
            onPressed: () {
              Navigator.of(context).pop(_controller.text);
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
              child: Text(
                "Ok",
                style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 250, 249, 246)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
