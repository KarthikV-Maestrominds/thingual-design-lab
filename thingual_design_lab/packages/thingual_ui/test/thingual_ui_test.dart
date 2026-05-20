import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:thingual_ui/thingual_ui.dart';

void main() {
  test('exports core UI primitives', () {
    final button = PrimaryButton(label: 'Test', onPressed: () {});
    expect(button, isA<PrimaryButton>());

    expect(AppColors.amber, isA<Color>());
  });
}
