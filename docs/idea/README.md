# SSH Manager — Product Idea & Agreed Requirements

> Status: Consolidated design decisions
>
> Scope: Android application built with Flutter. This document records decisions explicitly agreed during product discovery. It is not an implementation plan or a technical architecture specification.
>
> Last consolidated: 2026-12-28

## 1. Product Overview

SSH Manager is a mobile application for directly managing remote servers over SSH. The phone connects to servers itself; there is no application backend, Laravel service, or laptop relay involved.

The product is intended to make day-to-day server and project work practical from a phone, with a modern interactive terminal experience inspired by Warp.

### Product principles

- SSH connections are direct from the Android device to the target server.
- The application is local-first: user data stays on the device unless the user explicitly exports or backs it up.
- Remote execution must be truthful: never report success, completion, or progress that the SSH server has not confirmed.
- A Project is an organizational/configuration concept associated with a Server; it is not a deployment environment abstraction.
- The terminal is a real interactive shell over SSH/PTY, not a collection of one-off command executions.

## 2. Scope

### 2.1 Initial release

All features and decisions in this document are part of the initial product scope unless explicitly marked otherwise.

### 2.2 Later phase

The only feature explicitly deferred to a later phase is **SFTP File Manager** (see section 13).

## 3. Core Information Architecture

Primary navigation and flow:

`Servers → Projects → Project Terminal`

- The Servers screen is the main entry point after onboarding and app unlock.
- Selecting a Server opens the list of Projects associated with it.
- Selecting a Project opens its Terminal directly.
- Server settings are accessed separately from the Server and remain independent of Project settings.
- Project settings are available from within the Project experience.

### 3.1 Servers

A Server has, at minimum:

- Name
- Host
- Port
- Username
- Authentication configuration
- Optional Server Group
- Tags

The Servers list displays:

- Server name
- Number of associated Projects
- Connection status (Connected / Disconnected)

A Server can contain multiple Projects. Deleting a Project must not delete its Server.

Server create, edit, and delete operations are supported. Editing Server connection details affects the Projects that use that Server.

### 3.2 Server Groups and Tags

- Users can create and name Server Groups, for example Production, Development, or Personal.
- Servers can have flexible tags, for example Ubuntu, Docker, or AWS.
- Groups organize servers; tags provide additional classification and search/filter support.

### 3.3 Projects

A Project is associated with one Server and contains:

- Project name
- Project path on the remote Server
- Project type: Laravel, Node, Flutter, or Custom
- SSH key reference from the shared Key Library, when key authentication is used
- Project-specific Shortcuts and Shortcut Groups
- Project settings
- Project Notes
- Connection behavior preference (Manual or Auto Connect)

The Projects list displays the Project name, path, connection status, and project type.

The same real-world project may be configured more than once on different Servers. Each configuration is an independent Project record with its own path and settings. The app does not require users to classify these as Staging or Production environments.

### 3.4 Project Templates

Built-in templates are available for:

- Laravel
- Node
- Flutter
- Custom

Templates provide suggested Shortcuts and Groups. Before saving a Project, users can edit the suggested commands, rename or remove them, add commands, and reorder them.

Users can also:

- Create a custom template from scratch.
- Save a template based on an existing Project.
- Edit and delete custom templates.
- Reuse templates when creating Projects.

Templates must not contain Server credentials or other secrets.

### 3.5 Duplicate Project

Duplicating a Project copies its configuration, including Shortcuts and Groups. The user can select the destination Server and edit the Project name and path.

A duplicate does not copy:

- Terminal Sessions
- Command History

The duplicate retains a reference to the SSH Key if that key remains available in the Key Library.

### 3.6 Project Notes

- Each Project has its own plain-text Notes.
- Notes are stored locally and persist after the app is closed.
- Notes are separate from Terminal Output and Command History.

## 4. Shortcuts and Command Input

Shortcuts are command snippets that help users compose commands. They are **not** an independent command execution mechanism.

### 4.1 Shortcut behavior

- Selecting a Shortcut inserts its command into the current Command Input at the cursor position.
- The user can edit and review the inserted command.
- The user must explicitly press Enter to execute it.
- Selecting a Shortcut never executes a command automatically.
- Each Shortcut represents one command, not a multi-command script.

### 4.2 Organization and availability

- Shortcuts are organized into Groups, such as Git, Laravel, and Server.
- A Bottom Sheet displays Shortcuts. It is closed by default and opened with a dedicated control to preserve terminal space.
- Selecting a Shortcut closes the Bottom Sheet after inserting the command.
- Favorite Shortcuts are available for quick access within the Bottom Sheet.
- Global Shortcuts are available across Projects.
- Project Shortcuts are specific to one Project.
- Global and Project Shortcuts can be used together.

### 4.3 Variables

Built-in variables include:

- `{project_path}`
- `{project_name}`
- `{server_host}`

Global Shortcuts support the same variables and resolve them using the current Project context.

Users can define custom variables. When a Shortcut requiring custom values is selected, the app asks for those values, resolves the command, and inserts it into Command Input for review. It does not execute the command.

### 4.4 Global Search

Global Search is available throughout the app and searches:

- Servers
- Projects
- Shortcuts, including their Group

Selecting a result navigates directly to the corresponding item or context.

## 5. Terminal Experience

### 5.1 Terminal layout

The Project Terminal includes:

- A top bar showing Project name and connection status.
- A terminal display area showing the live remote shell and output.
- A Command Input pinned to the bottom of the screen and visually integrated with the terminal.
- A Shortcut Bottom Sheet that is hidden by default.

Command Input supports multiple lines.

### 5.2 Keyboard behavior and toolbar

- Enter executes the current command.
- With an external keyboard, Shift+Enter inserts a new line.
- On mobile, a custom toolbar appears above the system keyboard. It supplements the normal keyboard; it is not a replacement keyboard.
- The toolbar includes terminal-relevant keys such as Ctrl, Alt, Esc, Tab, and arrow keys.
- Ctrl and Alt are toggles: tapping one arms it for the next keypress, then it resets. For example, Ctrl followed by C sends Ctrl+C.

### 5.3 Real interactive shell

The terminal uses a real SSH PTY and the server's default Login Shell.

Interactive programs should be supported as far as the SSH/terminal implementation permits, including examples such as:

- vim
- nano
- htop
- mysql
- php artisan tinker

The app does not introduce per-Project command execution profiles or a configurable shell profile. It uses the server's default Login Shell.

### 5.4 Multiple Terminal Tabs

A Project can have multiple independent Terminal Tabs. Each Tab has its own SSH Shell Session.

- Default names: Terminal 1, Terminal 2, and so on.
- Users can rename Tabs.
- Each Tab has its own Command Input and current working directory.
- The app persists Tab names, order, current path, per-Tab settings, and the active Tab locally.
- When reopening a Project, the app creates new SSH sessions for the saved Tabs. It does not claim to restore the previous live shell process or its in-memory state.

When creating a new Tab, its initial path defaults to the current path of the Tab from which it was created (Last Used Path). The user can instead choose the Project Path for that new Tab.

Closing a Tab:

- If no command is running, close it directly.
- If a command is running, ask the user to confirm before closing.

### 5.5 Active Sessions and concurrent connections

- Multiple SSH connections to multiple Servers can remain active concurrently.
- Navigating between Projects does not automatically disconnect other active Sessions.
- Each Project/Terminal Tab has an independent Session.
- An Active Sessions screen lists Sessions across all Servers and Projects, showing Server name, Project name, Tab name, and connection status. Selecting an item navigates to that Session.

A configurable maximum number of active SSH Sessions is supported. The default limit is to be chosen during implementation/testing; it has not been numerically specified.

When the limit is reached and the user attempts to open another Terminal Session:

- Do not open the new Session.
- Explain that the active-session limit has been reached.
- Require the user to close an existing Session manually.
- Never disconnect an existing Session automatically to make room.

### 5.6 Connection behavior

Each Project has a previously selected connection behavior:

- Manual
- Auto Connect

Navigating to a Project does not force a connection when Manual is selected. Auto Connect follows the user's configured preference.

If a connection is lost, reconnection behavior follows the selected Manual or Auto Connect preference.

If SSH disconnects while a command is running:

- Treat the previous shell Session as ended.
- A subsequent connection creates a new Shell.
- Do not claim to restore the old process or continue the previous command.
- Clearly communicate that the previous Session ended and its running process was not restored.

### 5.7 Background Sessions and app exit

- The app should attempt to keep SSH Sessions active in the background.
- Use an Android Foreground Service when required, with a notification indicating active connections.
- Respect Android background execution and battery restrictions. Do not promise that the operating system will never terminate the process.
- If the user attempts to close the app while SSH Sessions are active, show a warning explaining that closing the app may terminate connections and running commands. Allow the user to continue closing or return to the app.

### 5.8 Command completion notifications

- When the app is in the background, notify the user when **each command** finishes.
- Do not send command-completion notifications while the app is in the foreground; the result is visible in the Terminal.
- Include the Project and Terminal Tab names in the notification.
- Notification settings are configurable independently for each Project.

### 5.9 Autocomplete and syntax highlighting

- Provide command and path autocomplete while typing, subject to capabilities of the server and active Shell.
- Suggestions appear in Command Input and are never executed automatically.
- Support terminal ANSI colors sent by the server.
- Provide syntax highlighting in the Terminal as far as practical.

### 5.10 Terminal Output and memory limits

- Terminal Output is held in memory for the active Session only.
- Terminal Output is never persisted to device storage.
- Output disappears when the app/session ends.
- Provide a configurable maximum in-memory Terminal Output size for each Tab.
- When the limit is exceeded, retain the newest output and discard the oldest output.
- The default size is to be selected during implementation/testing; no numeric value has been agreed.

### 5.11 Search in Terminal

- Search the currently available Output of the current Tab.
- Highlight matches and allow navigation between results.
- Do not search historical Output from ended Sessions because it is not persisted.

### 5.12 Copy and paste

Support:

- Selecting part of Terminal Output and copying it.
- Copying text and commands.
- Pasting multiline text.
- Touch-based text selection.
- Pasting a command into Command Input without automatically executing it.

### 5.13 Terminal appearance and typography

Terminal appearance is independent of the app-wide theme.

Built-in Terminal themes:

- Dark
- Light
- Dracula
- Nord
- One Dark

No custom Theme Editor is required.

Font settings include:

- Selecting from Monospace font families.
- Adjustable font size.
- Quick increase/decrease controls.
- Pinch-to-Zoom inside the Terminal.

### 5.14 Dangerous command protection

Provide configurable levels of protection for potentially dangerous commands:

- Detect risky commands and warn before execution.
- Identify the target Server and Project in the warning.
- Require an additional confirmation for high-risk commands.
- This is a warning and confirmation system, not an absolute command-blocking mechanism.
- Do not add a separate Production Mode or tie protection behavior to Server Groups.

## 6. SSH Servers, Authentication, and Security

### 6.1 Authentication methods

Support:

- SSH Private Key without a passphrase.
- SSH Private Key protected by a passphrase.
- SSH Password Authentication.

### 6.2 SSH Key Library

- Users can import a Private Key file from device storage.
- Import a secure internal copy; do not modify the original file.
- The Key Library is shared across Projects so one key can be reused by multiple Projects.
- Users can replace or delete a key in the library.
- Before deleting a key, show which Projects reference it.

### 6.3 Passphrase handling

- By default, offer to save the passphrase securely with the key.
- Allow users to opt out of saving it and enter it for each connection.

### 6.4 Secret storage

- Store passwords, passphrases, and private key material securely using Android Keystore-backed encryption.
- Never store secrets as plaintext.
- Never expose secrets in application logs or diagnostics.

### 6.5 Host fingerprint verification

- On first connection, show the SSH host fingerprint and ask the user to trust it.
- Store the trusted fingerprint locally.
- If the fingerprint changes, stop the connection and require the user to review and confirm the new fingerprint. Never accept a changed fingerprint silently.

### 6.6 Test Connection

When adding or editing a Server:

- Allow the user to test reachability and authentication before saving.
- Show success or failure and the reason where available.
- Do not persist the proposed Server details until the user explicitly saves them.

### 6.7 SSH Config import

Allow importing an OpenSSH `~/.ssh/config` file from device storage.

Read and import these fields when present:

- Host
- HostName
- Port
- User
- IdentityFile

Support importing multiple Server entries and let the user review and edit them before saving.

If referenced Private Key files are available, offer to import them securely into the Key Library.

`ProxyJump` is not supported. If an imported entry uses it, clearly report that limitation instead of silently importing an incomplete connection configuration.

### 6.8 SSH connectivity requirements

- Servers must be directly reachable by the device.
- SSH Jump Hosts / Bastion hosts are not supported.
- Port Forwarding / SSH Tunnels are outside the current scope.

### 6.9 Sensitive screen protections

- Prevent screenshots and screen recording only on screens that display sensitive data, not across the entire application.
- Sensitive values such as Passwords, Passphrases, and Private Keys are hidden by default.
- Provide a temporary reveal action when the user needs to inspect a secret.
- Clipboard contents are not automatically cleared after copying a secret; they remain until replaced by the user or the system.

## 7. App Lock and First-Run Experience

### 7.1 Mandatory App Lock setup

App Lock is mandatory before the user can use the application.

- Set up biometric authentication with a fallback PIN.
- If the device does not support biometrics, use the PIN.
- The user cannot bypass initial App Lock setup.

### 7.2 Automatic locking

The user chooses one of these predefined inactivity periods:

- Immediately
- 30 seconds
- 1 minute
- 5 minutes
- 15 minutes

The app locks after the selected inactivity period. Returning to the app follows this configured timeout rather than requiring authentication on every foreground return unconditionally.

### 7.3 Onboarding

On first launch, show a short, skippable onboarding flow explaining:

1. Adding a Server.
2. Creating a Project.
3. Configuring SSH authentication.
4. Opening the Terminal and using Shortcuts.

The user can replay onboarding from Settings.

## 8. Local Data, Backup, and Import/Export

### 8.1 Local-only model

- No user account is required.
- No cloud sync is provided.
- Each device maintains its own independent data.
- Moving data between devices is done through backup/restore or JSON export/import.

### 8.2 Encrypted Backup and Restore

Provide a password-protected encrypted backup that can be restored on another device.

The encrypted backup includes all app data, including sensitive authentication material:

- Servers and connection configuration
- Projects
- Server Groups and tags
- Shortcuts, Groups, Favorites, and templates
- App and Project settings
- SSH Private Keys
- Passwords
- Passphrases
- Other authentication secrets required to restore connections

The backup must be encrypted using the password chosen by the user. Sensitive data must not be exported in plaintext.

### 8.3 JSON Import/Export

In addition to encrypted backup, provide readable and editable JSON import/export for configuration data.

JSON includes configuration such as:

- Servers and non-secret connection settings
- Projects
- Groups and tags
- Shortcuts and templates
- Other non-secret settings

JSON explicitly excludes:

- Passwords
- Private Keys
- Passphrases
- Any other secrets

Encrypted Backup is the full-fidelity transfer format; JSON is a configuration-only interchange format.

## 9. Accessibility, Localization, and Feedback

### 9.1 Accessibility

Support accessibility from the initial release:

- Dynamic Text Scaling.
- Android TalkBack.
- Reduce Motion.
- Clear contrast and understandable connection/status states.
- Touch targets with appropriate sizes.

### 9.2 Localization

- Arabic and English are supported from the beginning.
- Arabic layouts support RTL.
- Terminal content remains LTR regardless of the selected app language.
- App language can be changed independently of the device language.

### 9.3 Haptic Feedback

Provide an app setting to enable or disable haptic feedback. Relevant interactions include:

- Selecting a Shortcut.
- Executing a command.
- Switching Tabs.
- Connecting or disconnecting.

## 10. Diagnostics

Provide a Diagnostics screen showing useful troubleshooting information, including:

- SSH and connection errors.
- Authentication failures.
- App version.
- SSH Engine version.

Diagnostics must hide secrets. Users can clear diagnostic logs.

## 11. Notifications and User Preferences

- Command completion notification settings are independent per Project.
- Haptic feedback has an app-level on/off setting.
- App Lock timeout is selected from the predefined values in section 7.
- Terminal theme is independent from the app theme.
- Session maximum and Terminal Output memory limit are configurable.

## 12. Explicitly Out of Scope

The following are not part of the current scope:

- Laravel/backend service or account system.
- Cloud synchronization.
- Laptop relay or desktop companion dependency.
- SSH Jump Hosts / Bastion / ProxyJump.
- Port Forwarding and SSH Tunnels.
- Home Screen Widgets.
- Custom Terminal Theme Editor.
- Automatic execution of Shortcuts.
- Multi-command scripts as Shortcuts.
- Automatic termination of an existing Session to make room for another.
- Restoration of a disconnected shell process after SSH loss.

## 13. Later Phase: SFTP File Manager

SFTP File Manager is the only feature explicitly deferred beyond the initial release.

It should reuse the Server's existing SSH connection and authentication configuration and support:

- Browse remote directories.
- Upload files.
- Download files.
- Create directories.
- Delete files/directories.
- Rename files/directories.

## 14. Values Not Yet Numerically Decided

These are intentionally left open for technical design and device/server testing. They are not invitations to reopen the product decisions:

- Default maximum number of active SSH Sessions.
- Default maximum in-memory Terminal Output size per Tab.
- The exact configuration ranges and validation for those two limits.

## 15. Product Decision Guardrails

When translating this document into UX, architecture, and implementation:

1. Do not reinterpret a Shortcut as an executor. It only inserts text into Command Input.
2. Do not persist Terminal Output. Command History and Project Notes are separate persistent data.
3. Command History is local and shared at Project level across that Project's Terminal Tabs. It survives app restarts until the user clears it. Selecting a historical command inserts it for review; it does not execute it.
4. Do not assume a Project is unique across Servers or force Staging/Production semantics.
5. Do not disconnect other Sessions just because the user navigates to another Project.
6. Do not claim a lost SSH process can be resumed after a connection failure.
7. Do not fabricate remote success or progress.
8. Do not silently ignore unsupported SSH Config directives such as ProxyJump.
9. Do not add extra deferred features: SFTP File Manager is the only explicitly deferred feature.
10. This document records agreed product behavior. Technical implementation choices should be designed separately and must preserve these behaviors.
