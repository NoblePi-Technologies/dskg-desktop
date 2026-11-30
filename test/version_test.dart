import 'package:flutter_test/flutter_test.dart';
import '../lib/version.dart';

void main() {
  test('the release name carries the commit, so a crash leads back to it', () {
    expect(releaseName('1.2.0', 'abcdef1234'), '1.2.0+abcdef1');
    expect(releaseName('1.2.0', ''), '1.2.0');
  });
}
