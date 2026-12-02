import 'package:fledge_flex/app/app.dart';
import 'package:fledge_flex/bootstrap.dart';

Future<void> main() async {
  await bootstrap(() => const App());
}
