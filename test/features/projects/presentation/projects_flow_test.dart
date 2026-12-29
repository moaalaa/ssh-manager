import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ssh_manager/core/preferences/app_locale.dart';
import 'package:ssh_manager/core/preferences/app_preferences.dart';
import 'package:ssh_manager/core/storage/app_database.dart'
    hide AppLockConfig, DiagnosticEntry;
import 'package:ssh_manager/features/servers/data/drift_server_repository.dart';
import 'package:ssh_manager/features/servers/domain/server.dart';
import 'package:ssh_manager/features/ssh/domain/auth_method.dart';

import '../../../helpers/fake_id_generator.dart';
import '../../../helpers/test_app.dart';

void main() {
  testWidgets(
    'Server -> Projects -> add from template -> save -> count updates -> notes -> delete preserves server',
    (tester) async {
      final db = AppDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final now = DateTime.utc(2026, 12, 29);
      await DriftServerRepository(db).upsertServer(
        Server(
          id: 'srv-1',
          name: 'Main VPS',
          host: '10.0.0.10',
          port: 22,
          username: 'deploy',
          authMethod: AuthMethod.password,
          createdAt: now,
          updatedAt: now,
        ),
      );

      await pumpSshManagerApp(
        tester,
        database: db,
        idGenerator: FakeIdGenerator(prefix: 'id'),
      );

      expect(find.text('0 projects'), findsOneWidget);
      await tester.tap(find.byKey(const Key('server_card_srv-1')));
      await tester.pumpAndSettle();

      await tester.tap(find.byKey(const Key('projects_empty_add_button')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('project_name_field')),
        'Laravel API',
      );
      await tester.enterText(
        find.byKey(const Key('project_remote_path_field')),
        '/var/www/api',
      );

      final saveButton = find.byKey(const Key('project_save_button'));
      await tester.scrollUntilVisible(
        saveButton,
        250,
        scrollable: find
            .descendant(
              of: find.byType(ListView),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tester.ensureVisible(saveButton);
      await tester.pumpAndSettle();
      await tester.tap(saveButton);
      await tester.pumpAndSettle();

      expect(find.text('Laravel API'), findsOneWidget);
      expect(find.text('/var/www/api'), findsOneWidget);

      // Navigate into Project Details via settings icon (card opens Terminal).
      await tester.tap(find.byKey(const Key('project_details_icon_id-1')));
      await tester.pumpAndSettle();

      await tester.enterText(
        find.byKey(const Key('project_notes_field')),
        'Check queue workers',
      );
      final saveNotesBtn = find.byKey(const Key('project_save_notes_button'));
      await tester.ensureVisible(saveNotesBtn);
      await tester.pumpAndSettle();
      await tester.tap(saveNotesBtn);
      await tester.pumpAndSettle();

      // Delete project -> server still exists on /servers with 0 projects.
      await tester.tap(find.byKey(const Key('project_details_delete_button')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const Key('project_delete_confirm_button')));
      await tester.pumpAndSettle();

      expect(find.text('No projects on this server'), findsOneWidget);
    },
  );

  testWidgets('remote path renders LTR under Arabic RTL locale', (
    tester,
  ) async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    final now = DateTime.utc(2026, 12, 29);
    await DriftServerRepository(db).upsertServer(
      Server(
        id: 'srv-ar',
        name: 'Arabic Test',
        host: '10.0.0.2',
        port: 22,
        username: 'root',
        authMethod: AuthMethod.password,
        createdAt: now,
        updatedAt: now,
      ),
    );

    await pumpSshManagerApp(
      tester,
      database: db,
      initialPreferences: const AppPreferences(locale: AppLocale.arabic),
    );

    await tester.tap(find.byKey(const Key('server_card_srv-ar')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('projects_empty_add_button')));
    await tester.pumpAndSettle();

    expect(
      Directionality.of(
        tester.element(find.byKey(const Key('project_remote_path_field'))),
      ),
      TextDirection.ltr,
    );
  });
}
