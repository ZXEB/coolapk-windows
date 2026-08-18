import 'package:flutter_test/flutter_test.dart';
import 'package:coolapk/logic/utils/token_util.dart';
import 'package:coolapk/theme/app_colors.dart';

void main() {
  test('TokenUtils generates valid Coolapk TokenV2', () {
    const device = '1234567890abcdef1234567890abcdef';
    final token = TokenUtils.getTokenV2(device);
    expect(token.startsWith('v2'), true);
    expect(token.length > 20, true);
  });

  test('Ember Studio Color Constants Check', () {
    expect(AppColors.primary.value, 0xFFC2410C);
    expect(AppColors.accent.value, 0xFFF59E0B);
    expect(AppColors.neutral.value, 0xFF78716C);
    expect(AppColors.background.value, 0xFFFAFAF9);
  });
}
