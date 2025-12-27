import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../providers/iptv_providers.dart';

class SearchChannelWidget extends HookConsumerWidget {
  const SearchChannelWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = useTextEditingController();
    final search = ref.watch(searchChannelProvider);
    return TextField(
      controller: controller,
      onChanged: (x) {
        ref.read(searchChannelProvider.notifier).state = x;
      },
      style: textDecorationTextStyle(Colors.black),
      decoration: InputDecoration(
        isDense: true,
        hintText: 'Search Channel...',
        prefixIcon: Icon(Icons.search),
        suffixIcon: search.isNotEmpty
            ? IconButton(
                onPressed: () {
                  controller.clear();
                  ref.read(searchChannelProvider.notifier).state = '';
                },
                icon: const Icon(Icons.clear),
              )
            : null,
        filled: true,
        errorMaxLines: 1,
        helperMaxLines: 0,
        fillColor: Colors.white,
        alignLabelWithHint: true,
        errorStyle: const TextStyle(height: 1, fontSize: 0),
        hintStyle: textDecorationTextStyle(Colors.black38),
        labelStyle: textDecorationTextStyle(Colors.black),
        prefixStyle: textDecorationTextStyle(Colors.black),
        helperStyle: textDecorationTextStyle(Colors.black),
        counterStyle: textDecorationTextStyle(Colors.black),
        floatingLabelStyle: textDecorationTextStyle(Colors.black),
        suffixStyle: textDecorationTextStyle(Colors.black),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 12,
          horizontal: 16,
        ),
        border: outlineInputBorder(Colors.grey),
        enabledBorder: outlineInputBorder(Colors.white),
        focusedBorder: outlineInputBorder(Colors.white),
        focusedErrorBorder: outlineInputBorder(Colors.red),
        disabledBorder: outlineInputBorder(Colors.white),
        errorBorder: outlineInputBorder(Colors.red.shade500),
      ),
    );
  }
}

TextStyle textDecorationTextStyle(
  Color color, {
  FontWeight fontWeight = FontWeight.w400,
  double fontSize = 13,
}) => TextStyle(
  color: color,
  letterSpacing: .5,
  fontSize: fontSize,
  fontWeight: fontWeight,
);

OutlineInputBorder outlineInputBorder(Color color, {double width = .5}) =>
    OutlineInputBorder(
      borderSide: BorderSide(width: width, color: color),
      borderRadius: BorderRadius.circular(8),
    );
