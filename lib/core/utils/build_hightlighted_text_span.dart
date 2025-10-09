import 'package:flutter/material.dart';

TextSpan buildHighlightedSpan(
  String text, {
  required String highlight, // the word to bold
  TextStyle? style,
  TextStyle? highlightStyle,
  bool caseSensitive = false,
  bool wholeWord = true, // use word boundaries
  bool firstOnly = false, // bold only first match if true
}) {
  final base = style ?? const TextStyle();
  final bold = highlightStyle ?? base.copyWith(fontWeight: FontWeight.w700);

  if (highlight.isEmpty) return TextSpan(text: text, style: base);

  final escaped = RegExp.escape(highlight);
  final pattern = wholeWord ? r'\b' + escaped + r'\b' : escaped;
  final reg = RegExp(pattern, caseSensitive: caseSensitive);

  final matches = reg.allMatches(text).toList();
  if (matches.isEmpty) return TextSpan(text: text, style: base);

  final children = <TextSpan>[];
  var last = 0;

  for (var i = 0; i < matches.length; i++) {
    final m = matches[i];
    if (m.start > last) {
      children.add(TextSpan(text: text.substring(last, m.start), style: base));
    }
    children.add(TextSpan(text: text.substring(m.start, m.end), style: bold));
    last = m.end;
    if (firstOnly) break;
  }

  if (last < text.length) {
    children.add(TextSpan(text: text.substring(last), style: base));
  }

  return TextSpan(children: children);
}
