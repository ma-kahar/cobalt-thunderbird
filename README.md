# Cobalt for Thunderbird

A clean, modern skin for Mozilla Thunderbird: one blue header, a soft grey canvas with white rounded panels,
flat message rows with a blue selection bar, calm hover states and short transitions. It follows Thunderbird's
theme automatically, so you get a matching **light** and **dark** look.

It is plain CSS (`userChrome.css` and `userContent.css`). There is no extension, no JavaScript and nothing
running in the background.

| Light | Dark |
|---|---|
| ![Mail, light](docs/screenshots/mail-light.png) | ![Mail, dark](docs/screenshots/mail-dark.png) |

> Repository: <https://github.com/ma-kahar/cobalt-thunderbird> · Issues and pull requests welcome.
>
> **Just want the colours?** [Cobalt Lite](https://github.com/ma-kahar/cobalt-thunderbird/releases/tag/lite-v1.0.0)
> is a colours-only theme (`.xpi`, no CSS install needed). The full skin below restyles layout, lists, compose, calendar and more.
>
> | Light | Dark |
> |---|---|
> | ![Cobalt Lite, light](atn/lite-mail-light.png) | ![Cobalt Lite, dark](atn/lite-mail-dark.png) |
>
> ![Cobalt Lite, calendar](atn/lite-calendar-light.png)
>
> Built and tested on **Thunderbird 161, Windows 11**. Not affiliated with or endorsed by Mozilla or MZLA.
> Thunderbird is a trademark of the Mozilla Foundation.

---

## Contents

- [What it styles](#what-it-styles)
- [Screenshots](#screenshots)
- [Requirements](#requirements)
- [Install](#install) · [Manual install](#manual-install) · [Uninstall](#uninstall)
- [Light, dark and density](#light-dark-and-density)
- [Customising](#customising)
- [How it works](#how-it-works)
- [Performance](#performance)
- [Compatibility and limitations](#compatibility-and-limitations)
- [Troubleshooting](#troubleshooting)
- [Contributing](#contributing)
- [License](#license)

---

## What it styles

| Area | What you get |
|---|---|
| **Main window** | Blue header that joins the menu bar, tabs and toolbar into one band; white active-tab pill; rounded search box; grey app rail with a blue marker |
| **Folder pane** | Rounded white panel, blue "New Message" button, plain blue unread counts, selection bar that animates in |
| **Message list** | Flat rows with separators, a 14/13/12 px type scale, pale-blue selected row with a blue bar, star and "⋮" buttons only on hover, blue sender, date and dot for unread mail, blue dot for threads with unread replies |
| **Reading pane** | 20 px semibold subject (clamped to three lines), grey labels, blue recipient links, outlined action buttons, grey attachment bar with middle-ellipsis file names |
| **Compose** | Underline-only address rows, rounded recipient pills (blue marker for addresses not in your address book, red outline for invalid ones), large subject, grey format bar, attachment tray, blue Send button, Segoe UI 11 pt body |
| **Calendar** | Rounded panels, segmented Day / Week / Multiweek / Month control, blue "today" badge and column, red "now" line, events as pale tints with a coloured left edge taken from each calendar's own colour |
| **Contacts** | Three rounded panels, blue "New Contact" button, flat contact rows with avatar and blue selection bar, large details heading, styled editor |
| **Tasks** | Styled list (blue in progress, red overdue, struck-through when completed), details pane that wraps very long titles, add-task bar |
| **Today pane** | Rounded card with the agenda |
| **Dialogs** | Event, task and reminder windows: blue primary buttons, red Delete, rounded inputs, blue focus rings |
| **Everywhere** | Rounded 8 px menus with soft shadows, slim scrollbars, blue checkboxes, radios, toggles and text selection, Segoe UI Variable font |

Thunderbird's own accent is green in several places. The skin remaps those colour tokens to blue so nothing
green is left behind.

## Screenshots

Every screenshot uses a throwaway demo profile with invented people on the reserved `example.com` domain.

| | Light | Dark |
|---|---|---|
| **Mail** | ![](docs/screenshots/mail-light.png) | ![](docs/screenshots/mail-dark.png) |
| **Calendar** | ![](docs/screenshots/calendar-light.png) | ![](docs/screenshots/calendar-dark.png) |
| **Contacts** | ![](docs/screenshots/contacts-light.png) | ![](docs/screenshots/contacts-dark.png) |
| **Tasks** | ![](docs/screenshots/tasks-light.png) | ![](docs/screenshots/tasks-dark.png) |
| **Compose** | ![](docs/screenshots/compose-light.png) | ![](docs/screenshots/compose-dark.png) |

The compose window's title bar is green in these shots because it follows the Windows accent colour. See
[limitations](#compatibility-and-limitations).

## Requirements

- Thunderbird 161 (tested). Other recent releases will probably work, but see
  [compatibility](#compatibility-and-limitations).
- Windows 11 for the intended look. The skin uses the Segoe UI font family, which ships with Windows. On other
  systems Thunderbird falls back to the system UI font.
- PowerShell 5.1 or newer to use the installer. You can also [install by hand](#manual-install).
- The **Cards** layout in the message list (View → Layout → Message List, or the list's display menu).

## Install

1. **Close Thunderbird completely** (File → Exit). The installer refuses to run while it is open.
2. Find your profile folder. In Thunderbird open **Help → Troubleshooting Information → Profile Folder**, or look
   under `%APPDATA%\Thunderbird\Profiles`. The active one is listed in `%APPDATA%\Thunderbird\profiles.ini`.
3. From the folder you cloned or unzipped, run:

   ```powershell
   .\install.ps1 -Profile "$env:APPDATA\Thunderbird\Profiles\<your-profile>"
   ```

   The script:
   - copies `chrome\userChrome.css` and `chrome\userContent.css` into the profile's `chrome` folder,
   - backs up any CSS files that were already there as `*.bak` (it never overwrites an existing backup),
   - adds this line to the profile's `user.js`, which Thunderbird needs before it will read custom CSS:

     ```js
     user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
     ```
4. Start Thunderbird.

If PowerShell blocks the script, run it once with
`powershell -ExecutionPolicy Bypass -File .\install.ps1 -Profile "<path>"`.

### Manual install

1. Close Thunderbird.
2. Create a `chrome` folder inside your profile folder if it does not exist.
3. Copy `chrome/userChrome.css` and `chrome/userContent.css` into it.
4. Add the `user_pref` line above to `user.js` in the profile folder (create the file if needed). Alternatively open
   **Settings → General → Config Editor** and set
   `toolkit.legacyUserProfileCustomizations.stylesheets` to `true`.
5. Start Thunderbird.

## Uninstall

```powershell
.\install.ps1 -Profile "$env:APPDATA\Thunderbird\Profiles\<your-profile>" -Uninstall
```

This restores your previous CSS files from the `*.bak` backups if they exist and otherwise removes the skin files.
The `user.js` preference stays in place. It does nothing without CSS files. To undo it as well, delete that line.

## Light, dark and density

The skin follows Thunderbird's theme. You do not configure anything in the CSS.

- **Light:** choose the **Light** theme, or **System theme — auto** on a light Windows setting.
- **Dark:** choose the **Dark** theme, or **System theme — auto** on a dark Windows setting.

Change it under **Add-ons and Themes → Themes** (app menu ☰). The switch is instant, with no restart.

Density (**View → Density**): Compact, Default and Relaxed all render cleanly.

## Customising

Colours, radii and motion are CSS variables with the `--cb-` prefix at the top of `userChrome.css`:

| Variable | Meaning | Light | Dark |
|---|---|---|---|
| `--cb-blue` | Accent colour (buttons, links, unread, focus) | `#0f6cbd` | `#2b88d8` |
| `--cb-brand-bg` | Header band | `#0f6cbd` | `#0b3f6b` |
| `--cb-canvas` | Window background behind the panels | `#f5f5f5` | `#1f1f1f` |
| `--cb-panel` | Panel and list background | `#ffffff` | `#292929` |
| `--cb-sel` / `--cb-sel-strong` | Selected row / pressed state | `#ebf3fc` / `#cfe4fa` | `#1f3347` / `#29496b` |
| `--cb-text`, `--cb-text-dim` | Primary and secondary text | `#242424`, `#616161` | `#f0f0f0`, `#adadad` |
| `--cb-radius`, `--cb-radius-lg` | Corner radius for controls / panels | `4px`, `8px` | same |

The dark values live in the `@media (prefers-color-scheme: dark)` block at the end of the file. The Address Book
lives in a separate content page, so `userContent.css` carries its own small copy of the tokens, in light and in
dark.

Tips:

- **Different accent:** change `--cb-blue` (and its `-hover` / `-press` siblings) in both the light and the dark block.
- **Solid-colour events instead of tints:** delete the "CALENDAR EVENTS: tint style" block.
- **Reload:** Thunderbird reads these files only at startup, so quit and restart after every change.
- **Finding a selector:** enable the Browser Toolbox (Settings → Developer, then `Ctrl+Alt+Shift+I`) to inspect
  an element. The stock stylesheets are inside `C:\Program Files\Mozilla Thunderbird\omni.ja`, which is a zip file
  (look under `chrome/classic/skin/...` and `chrome/calendar/skin/...`).

## How it works

| File | Purpose |
|---|---|
| `chrome/userChrome.css` | Thunderbird's own windows: main window, compose, calendar, tasks, dialogs |
| `chrome/userContent.css` | Content pages: the Address Book (`about:addressbook`), the compose editor body, message body links and quotes, `about:` pages such as Add-ons |
| `install.ps1` | Installer and uninstaller |

Thunderbird loads these two files from the profile's `chrome` folder when the
`toolkit.legacyUserProfileCustomizations.stylesheets` preference is `true`.

- User style sheets lose to Thunderbird's own styles unless a rule is `!important`, which is why most rules are.
- Most colours go through the `--cb-*` variables, and Thunderbird's own tokens (`--layout-background-*`,
  `--selected-item-color`, `--primary`, the calendar `--view*` hooks and so on) are pointed at them.
- Dark mode is one `@media (prefers-color-scheme: dark)` block per file. It redefines the variables, then
  overrides the few values that were hard-coded for light.
- The task list uses XUL tree pseudo-elements (`::-moz-tree-row(...)`), the Address Book needs its own
  `@-moz-document url-prefix("about:addressbook")` section, and events get their colour from each calendar's
  `--item-backcolor`.

## Performance

The skin is static CSS, with no JavaScript and no extension. It was written to stay cheap:

- no `transition: all`, no `backdrop-filter`, no `will-change`,
- transitions are 100–200 ms on colour and shadow only,
- one short one-off animation (the folder selection bar),
- a handful of simple universal rules (font family, scrollbar), everything else scoped to specific elements.

It has not been formally benchmarked. If you notice a slowdown, rename `userChrome.css` and restart to compare.

## Compatibility and limitations

- **Thunderbird versions.** Thunderbird renames internal selectors between releases, so on versions other than
  161 some rules may stop matching. The skin degrades to stock styling rather than breaking.
- **Windows only, as designed.** Fonts assume Segoe UI. Other platforms are untested.
- **Title bars** (compose, event dialog, popups) follow your Windows accent colour. A skin cannot change them.
- **System dialogs** such as "Save message?" and "Delete this event?" keep their native look.
- **Table view:** an unread thread parent is bold and underlined but not blue.
- **Narrow panes:** list headers truncate ("Inb…", "Quick Fil…") when the pane is squeezed.
- **Future tokens:** if a new Thunderbird release adds more green accent tokens, some green may return.
- **Tested layout:** Cards layout, one machine, the window sizes used for the screenshots.

## Troubleshooting

**Nothing changed after install.** Check that Thunderbird was fully closed (look for `thunderbird.exe` in Task
Manager), that `chrome\userChrome.css` is inside the profile you actually use, and that the
`toolkit.legacyUserProfileCustomizations.stylesheets` preference is `true` (Settings → General → Config Editor).

**Only some parts are styled.** Address Book and Add-ons styling come from `userContent.css`. Make sure both files
were copied.

**Dark theme looks half light.** Make sure you installed the current `userChrome.css` and `userContent.css`. The
dark variant is in both.

**Colours look wrong after a Thunderbird update.** Restore the previous version, or open an issue with your
Thunderbird version and a screenshot.

## Contributing

Issues and pull requests are welcome. Helpful reports include your Thunderbird version, Windows version, the theme
(light or dark) and a screenshot. Please keep new rules scoped (avoid broad `*` selectors), use the `--cb-*`
variables instead of literal colours, and add a dark counterpart for anything that sets a literal colour.

## License

[MIT](LICENSE). The screenshots use invented data.
