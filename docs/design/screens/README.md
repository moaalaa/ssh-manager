# Screen Inventory

This is the initial screen inventory derived from [Product Requirements](../../idea/README.md), not a claim that detailed layouts are approved.

## Navigation model

Primary flow: Servers → Projects → Project Terminal. A server can contain multiple projects. The same logical project on two servers is represented by independent project configurations.

## Screen inventory

| Area | Screen | Purpose / key content | Status |
|---|---|---|---|
| Onboarding | Welcome / setup | Optional guided setup | Inventory |
| Servers | Servers list | Server name, project count, connection state, groups/tags, search, CRUD | [Specified](servers.md#1-servers-list-servers-via-serversshellview) |
| Servers | Add / edit server | Host, port, username, authentication, grouping/tags, connection test, save | [Specified](servers.md#2-add--edit-server-serversnew-serversserveridedit) |
| Servers | Server details | Server configuration and related projects/actions | [Specified](servers.md#3-server-details-serversserverid) |
| Projects | Projects list | Project name, path, type, state, search, create/edit/duplicate/delete | [Specified](projects.md#1-projects-list-serversserveridprojects) |
| Projects | Add / edit project | Name, path, type/template, key reference, shortcuts, connection behavior, notes/settings | [Specified](projects.md#2-add--edit-project-serversserveridprojectsnew-serversserveridprojectsprojectidedit) |
| Projects | Project details / notes | Project metadata and persistent plain-text notes | [Specified](projects.md#3-project-details-notes--settings-serversserveridprojectsprojectid) |
| Terminal | Project terminal | Connection state, tabs, output, command input, terminal toolbar, shortcuts access | [Specified](terminal.md) |
| Terminal | Terminal tabs management | Create, rename, reorder, switch, close; independent sessions | [Specified](sessions.md#2-terminal-tabs-management-inside-projectterminalscreen) |
| Sessions | Active sessions | Sessions by server, project, tab, and status | [Specified](sessions.md#1-active-sessions-sessions-via-sessionsshellview) |
| Shortcuts | Shortcuts browser | Global/project shortcuts, groups, favorites, variables, insert into input | [Specified](shortcuts.md#1-shortcuts-bottom-sheet-inside-projectterminalscreen) |
| Shortcuts | Shortcut editor | Create/edit/delete snippets and group/favorite settings | [Specified](shortcuts.md#2-global-shortcuts-manager-shortcuts) |
| Templates | Templates browser/editor | Built-in and custom project templates; edit and reuse | [Specified](projects.md#5-project-templates-browser--editor-templates-templatesnew-templatestemplateidedit) |
| Keys | SSH key library | Import, replace, inspect usage, safely delete keys | [Specified](servers.md#5-ssh-key-library-keys) |
| Import | SSH config import | Parse device config, review/edit entries, import available keys, surface unsupported ProxyJump | [Specified](servers.md#6-ssh-config-import-review-serversimport-config) |
| Search | Global search | Search servers, projects, and shortcuts | Global interaction |
| Settings | App settings | Theme, language, haptics, app lock timeout, session limit, diagnostics, onboarding replay | Inventory |
| Security | App lock | Biometric/PIN authentication and fallback | Mandatory gate |
| Security | Key / secret handling | Secure reveal and key usage confirmations | Cross-screen patterns |
| Diagnostics | Diagnostics | Sanitized SSH/auth errors, app and SSH engine versions, clear logs | Inventory |
| System | Confirmation / feedback surfaces | Destructive/high-risk confirmations and operation outcomes/errors | Cross-screen patterns |

Some items may become dialogs, sheets, or nested routes rather than standalone pages. Detailed specs must decide this.

## Screen specification template

Every screen specification should document:
1. Purpose and user task.
2. Entry/exit routes and navigation behavior.
3. Layout, hierarchy, scrolling, safe areas, and keyboard behavior.
4. Reusable and screen-specific components.
5. Data displayed and its source/owner.
6. Actions, validation, side effects, and confirmations.
7. Relevant initial/loading/empty/populated/error/disabled/disconnected/success states.
8. Back behavior and state preservation.
9. Accessibility, localization, and RTL/LTR behavior.
10. Responsive behavior, including orientation and larger screens if supported.
11. Important widget, interaction, and state tests.

## Specification workflow

1. Validate inventory against product requirements.
2. Specify the primary flow first: Servers list → Projects list → Project Terminal.
3. Specify supporting screens and cross-screen patterns.
4. Extract reusable components only after repeated patterns are visible.
5. Link screens to components and components to consuming screens.
6. Review each specification before implementation.

Do not ask again about behavior already decided in product requirements. Ask only when a genuine unresolved decision blocks specification.