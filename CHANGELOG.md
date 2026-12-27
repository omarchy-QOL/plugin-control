# Changelog

Notable changes are recorded here for each published release.

## [Unreleased]

- Hide and show the bar icon again when you change `tray-icon-hidden`. Omarchy
  4.6 no longer lets plugins write that setting themselves, and the change was
  ignored without a word.
- Mark a failed action on the bar icon on a cloned or replaced bar too.
- Let you act on plugins while an update check is still running. A slow remote
  used to block every action with "another plugin action is already running".
- Free a plugin as soon as it is added in the terminal, not only after you
  pressed Enter there.
- Stop reporting an action as failed when it finished just as its status was
  read.

## [0.3.8] - 2026-12-26

- Open **Plugin settings** and **Keybindings** in the editor you chose in
  Omarchy, whichever that is. With Plain, the default of new Omarchy installs,
  nothing opened, and Neovim opened empty files next to yours. The
  notification now names the line of your shortcut.

## [0.3.7] - 2026-12-06

- Select palette rows by pointer only when the pointer actually moves. Rows
  rebuilt under a resting pointer took the selection, so Enter after typing a
  query could open a different plugin than the top match.

## [0.3.6] - 2026-12-06

- Roll back only the checkout an Add created. A failed Add removed every
  plugin directory that appeared meanwhile, including one added from another
  terminal. It now removes only new checkouts cloned from the confirmed
  repository.
- Connect the theme reload to `Commons.Color` as well. The marketplace's
  Qt 6.12 check still flagged this last bare `Color` reference.

## [0.3.5] - 2026-12-06

- Add installs the commit the confirmation dialog shows as reviewed, not
  whatever the repository's default branch holds by then. Plugin Control
  checks out that commit and validates it before enabling the plugin, and
  removes the plugin again when the commit is missing from the branch history
  or declares another ID. Plugins without a reviewed commit say in the dialog
  that the latest, unreviewed commit is installed.
- Leave other plugins' Git indexes untouched when building the plugin list.
  The status check refreshed them and saved them as private 0600 files.
- Run native plugin commands and Git with the user's umask, so plugins added,
  updated or pinned from Plugin Control get the same file modes as from the
  command line instead of private 0700 and 0600 ones.
- Refresh the plugin list after Add and Update once the restarted shell
  answers. Omarchy's restart returns earlier, so the palette could keep showing
  a just-added plugin as available.
- Make clean removal leave no Plugin Control data behind. It deleted the
  settings while the plugin was still loaded, and the settings watcher
  recreated them before native removal finished. User data is now deleted
  after native removal, including the runtime lock directory.
- Refer to the Omarchy palette as `Commons.Color`, because Qt 6.12 adds its
  own `Color` type that shadows the bare name.

## [0.3.4] - 2026-12-02

- End an unfinished paste within two seconds even when the palette is torn
  down mid-read. The shell kills only the helper it started, which used to be
  the time limit itself, so the clipboard reader below it could keep running.

## [0.3.3] - 2026-11-18

- Accept marketplace catalogs up to 64 MiB and 25,000 plugins, compressed in
  transit. The catalog outgrew the previous 16 MiB and 5,000-plugin limits,
  which left fresh installs with local plugins only and no marketplace details
  or previews.

## [0.3.2] - 2026-11-18

- Draw the bar icon about a sixth larger on Omarchy 4.5. That release fits
  every bar glyph to one box size, which shrank the Plugin Control box against
  the icons beside it; it now keeps the proportion it had before.
- Draw the bar icon without colour fringes and on whole pixels, so its edges
  stay clean at the larger size.

## [0.3.1] - 2026-11-18

- Stop the search field from reading the clipboard on its own. A clipboard
  owner could previously stall or bloat the shared shell with an oversized or
  never-ending text offer.
- Paste with Ctrl+v, Shift+Insert, or middle-click through a helper limited in
  size and time; it inserts one line of at most 256 characters.
- Keep the cursor visible when the query is longer than the search field.

## [0.3.0] - 2026-11-08

- Show a delayed marketplace preview beside the picker, adapted from Metaplug.
- Make the six footer controls and visible dialog actions clickable with exact,
  tested pointer targets.
- Use compact three-line result rows with direct repository links and clearer
  action, source, and warning labels.
- Keep marketplace presentation separate from local plugin lifecycle state.
- Show installed manifest versions independently and explain unverified
  marketplace versions without using GitHub release tags as replacements.
- Support larger marketplace catalogs without truncating valid downloads.

## [0.2.1] - 2026-08-22

- Add safe update checks and one action menu for adding, updating, enabling,
  disabling, and removing plugins.
- Add richer marketplace details, activity totals, and on-demand previews.
- Adopt marketplace catalog schema 2 and keep the last usable catalog when a
  source has a recoverable failure.
- Make YAML settings strict and live, including optional background dimming.
- Make submenu keys, focus, status feedback, and settings navigation reliable.
- Restart Omarchy Shell after successful additions and changed updates.
- Keep development symlinks outside automatic update and source-removal paths.

## [0.1.7] - 2026-08-16

- Split the backend and palette into focused modules.
- Add direct Add, Remove, Enable, and Disable actions for each plugin state.
- Improve catalog refresh feedback while keeping startup cache-only.
- Keep settings and cached data in stable namespaced paths.

## [0.1.6] - 2026-08-15

- Validate and document clean self-removal against a live Omarchy shell.

## [0.1.5] - 2026-08-15

- Simplify settings and repair command, confirmation, and information keys.
- Apply saved tray visibility immediately.
- Add guarded self-removal with a choice to preserve or delete user data.
- Support large plugin catalogs without shell argument-size limits.

## [0.1.4] - 2026-08-15

- Add lifecycle controls for starting, stopping, and removing Plugin Control.
- Refine palette interaction and make helper actions easier to discover.

## [0.1.3] - 2026-08-15

- Improve keyboard control, query handling, selection, and palette feedback.

## [0.1.2] - 2026-08-15

- Refine command typing and completion for faster, more stable interaction.

## [0.1.1] - 2026-08-15

- Add the bar launcher so Plugin Control is available from Omarchy Shell.

## [0.1.0] - 2026-08-15

- Publish the first Plugin Control palette with plugin add and remove flows.

[0.3.8]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.7...v0.3.8
[0.3.7]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.6...v0.3.7
[0.3.6]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.5...v0.3.6
[0.3.5]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.4...v0.3.5
[0.3.4]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.3...v0.3.4
[0.3.3]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.2...v0.3.3
[0.3.2]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.1...v0.3.2
[0.3.1]: https://github.com/omarchy-QOL/plugin-control/compare/v0.3.0...v0.3.1
[0.3.0]: https://github.com/omarchy-QOL/plugin-control/compare/v0.2.1...v0.3.0
[0.2.1]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.7...v0.2.1
[0.1.7]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.6...v0.1.7
[0.1.6]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.5...v0.1.6
[0.1.5]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.4...v0.1.5
[0.1.4]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.3...v0.1.4
[0.1.3]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.2...v0.1.3
[0.1.2]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/omarchy-QOL/plugin-control/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/omarchy-QOL/plugin-control/releases/tag/v0.1.0
