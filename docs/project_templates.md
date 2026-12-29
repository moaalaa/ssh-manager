# Project Templates

- **Version added:** v0.1.0
- **Status:** active

## Summary

Provides built-in read-only templates (`Laravel`, `Node.js`, `Flutter`, `Custom`) and user-defined custom secret-free Project Templates supporting shortcut/group add, rename, remove, reorder, reuse during Project creation, and saving from an existing Project (`Product Requirements §3.4`).

## Input

- **Built-in templates:** `BuiltInProjectTemplates.all` (immutable, in-code, read-only).
- **Custom template drafts:** Name, `ProjectType`, optional description, and ordered `ShortcutGroupDraft` / `ShortcutItemDraft` lists.
- **Persistence reads:** `ProjectTemplates`, `TemplateShortcutGroups`, `TemplateShortcuts` in Drift schema v3.

## Output

- **Screens:** `TemplatesScreen` (`/templates`) and `TemplateFormScreen` (`/templates/new`, `/templates/:templateId/edit`).
- **Storage writes:** Secret-free custom template rows persisted atomically in Drift schema v3.
- **State emitted:** `AsyncNotifier<List<ProjectTemplate>>` (`templatesControllerProvider`).

## Flow

1. `TemplatesScreen` lists built-in templates (read-only) and custom templates (edit/delete).
2. `TemplateFormScreen` validates via `ProjectValidator.validateTemplate` and persists via `TemplatesController.saveCustomTemplate`.
3. `ProjectDetailsScreen` calls `saveFromProject` to capture an existing Project's shortcut groups/commands as a new secret-free custom template.
4. `ProjectFormScreen` lets users select any built-in or custom template to seed editable shortcut groups/commands before saving.

## Files

- `lib/features/projects/domain/project_template.dart` - `TemplateShortcutItem`, `TemplateShortcutGroup`, `ProjectTemplate`, and `BuiltInProjectTemplates`.
- `lib/features/projects/domain/project_management_service.dart` - Template listing, custom CRUD, `saveTemplateFromProject`, and built-in delete/modify guards.
- `lib/features/projects/data/drift_project_repository.dart` - Drift persistence for custom templates.
- `lib/features/projects/presentation/shortcut_groups_editor.dart` - Shared shortcut group/command editor.
- `lib/features/projects/presentation/templates_screen.dart` - Built-in and custom template browser.
- `lib/features/projects/presentation/template_form_screen.dart` - Custom template create/edit form.

## What it touches

- Drift schema v3 tables: `project_templates`, `template_shortcut_groups`, `template_shortcuts`.
- Routes: `/templates`, `/templates/new`, `/templates/:templateId/edit`.
- Linked from `ProjectsListScreen` and `SettingsShellView`.

## Tests

- `test/features/projects/domain/project_management_service_test.dart` - Built-in delete guard, custom CRUD, and `saveTemplateFromProject`.
- `test/features/projects/presentation/templates_screen_test.dart` - Built-in display and custom template creation.
