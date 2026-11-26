import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_usul_ve_tala/oyun_usul_ve_tala.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(usulTalaConfig.title.length, 33);
    expect(usulTalaConfig.tagline.length, 33);
    for (final s in usulTalaConfig.tutorial) {
      expect(s.text.length, 33);
    }
    expect(usulTalaConfig.gameId, usulTalaId);
    expect(usulTalaRules.gameId, usulTalaId);
  });

  test('bölümler kurulur ve doğrulanır', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(usulTalaRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: usulTalaId, optionalMechanics: usulTalaRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(usulTalaRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
