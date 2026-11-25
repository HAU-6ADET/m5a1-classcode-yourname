import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

// Runs lib/shape_demo.dart the way `dart run lib/shape_demo.dart` does and checks what main() prints.
Future<ProcessResult> runProgram(String path) async {
  final process = await Process.start(Platform.resolvedExecutable, ['run', path]);
  await process.stdin.close();
  final out = process.stdout.transform(utf8.decoder).join();
  final err = process.stderr.transform(utf8.decoder).join();
  final code = await process.exitCode.timeout(const Duration(seconds: 90));
  return ProcessResult(process.pid, code, await out, await err);
}

void main() {
  group('main() in lib/shape_demo.dart', () {
    test('lib/shape_demo.dart exists and declares main()', () {
      final file = File('lib/shape_demo.dart');
      expect(file.existsSync(), isTrue, reason: 'Keep your program in lib/shape_demo.dart.');
      expect(file.readAsStringSync(), matches(RegExp(r'\bmain\s*\(')),
          reason: 'lib/shape_demo.dart needs a main() function so `dart run` can start it.');
    });

    test('runs without error and prints each shape with its area', () async {
      final result = await runProgram('lib/shape_demo.dart');
      expect(result.exitCode, equals(0),
          reason: '`dart run lib/shape_demo.dart` must finish without an error.\n${result.stderr}');
      final output = result.stdout as String;
      expect(output, contains('Circle area: 78.54'), reason: 'Print a circle of radius 5 as `Circle area: 78.54`.');
      expect(output, contains('Rectangle area: 24.00'), reason: 'Print a 4 by 6 rectangle as `Rectangle area: 24.00`.');
    }, timeout: const Timeout(Duration(minutes: 2)));
  });
}
