import 'package:flutter_test/flutter_test.dart';
import 'package:tech/core/constants/app_strings.dart';
import 'package:tech/core/di/dependency_injection.dart';
import 'package:tech/features/home/presentation/cubits/home_cubit.dart';
import 'package:tech/tech.dart';

void main() {
  setUpAll(() async {
    await getIt.reset();
    getIt.registerLazySingleton<HomeCubit>(HomeCubit.new);
  });

  tearDownAll(() async {
    await getIt.reset();
  });

  testWidgets('Home title smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TechApp());
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.homeTitle), findsOneWidget);
  });
}
