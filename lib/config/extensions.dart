import 'dart:convert' show json, jsonDecode;

import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:http/http.dart';

extension RefExtension on Ref {
  Future<dynamic> apiGet(String endpoint) async {
    try {
      final url = Uri.parse(endpoint);
      final response = await get(url);
      // log('RESPONSE: $endpoint ${response.body}');

      if (response.statusCode != 200) {
        throw 'Request failed (${response.statusCode})';
      }
      final data = jsonDecode(response.body);

      return data;
    } catch (e) {
      throw e.toString();
    }
  }
}

// screen size
extension ScreenTypeExtension on BuildContext {
  bool get isMobile => MediaQuery.of(this).size.width < 600;
  bool get isTablet =>
      MediaQuery.of(this).size.width >= 600 &&
      MediaQuery.of(this).size.width < 1200;
  bool get isDesktop => MediaQuery.of(this).size.width >= 1200;
  bool get isLarge => MediaQuery.of(this).size.width >= 1920;
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  /// Push to a new screen and return the future
  Future<T?> push<T>(Widget screen) =>
      Navigator.push<T>(this, MaterialPageRoute(builder: (_) => screen));

  /// Push and replace current screen and return the future
  Future<T?> pushReplacement<T, TO>(Widget screen) =>
      Navigator.pushReplacement<T, TO>(
        this,
        MaterialPageRoute(builder: (_) => screen),
      );

  /// Push and clear all previous screens and return the future
  Future<T?> pushAndRemoveUntil<T>(Widget screen) =>
      Navigator.pushAndRemoveUntil<T>(
        this,
        MaterialPageRoute(builder: (_) => screen),
        (route) => false,
      );

  void pop() => Navigator.pop(this);

  /// Shorthand for Theme.of(context)
  ThemeData get theme => Theme.of(this);

  /// Shorthand for Theme.of(context).textTheme
  TextTheme get text => theme.textTheme;

  /// Shorthand for Theme.of(context).colorScheme
  ColorScheme get color => theme.colorScheme;
}

extension ResponseExtension on Response {
  String get errorMessage {
    try {
      if (body.isNotEmpty) {
        final Map<String, dynamic> jsonBody = json.decode(body);
        return jsonBody['error'] ??
            jsonBody['message'] ??
            'Something went wrong: ${reasonPhrase.toString()}';
      } else {
        return 'Something went wrong: ${reasonPhrase.toString()}';
      }
    } catch (e) {
      return 'Error parsing response body';
    }
  }
}
