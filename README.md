# TaskRabbit

TaskRabbit is a personal task manager delivered as a single, self-contained HTML file.
It requires no installation, account, server, or internet connection, and runs in any
modern browser on Windows, macOS, Linux, and mobile devices.

---

## Contents

| File           | Purpose                                                                  |
|----------------|--------------------------------------------------------------------------|
| `TaskRabbit.html`   | The application. Open it in a browser to use TaskRabbit.                  |
| `quickadd.ahk` | Optional global hotkey (`Alt+A`) for adding tasks from anywhere. Windows only. |
| `LICENSE`      | MIT License.                                                             |

`TaskRabbit.html` contains the entire application: markup, styles, and scripts. It can be
copied, emailed, or stored in cloud storage and will continue to work unchanged.

---

## Usage

Open `TaskRabbit.html` in a browser. Bookmarking it or pinning it as a tab is recommended.

Tasks are organized into four sections:

| Section        | Description                                                                  |
|----------------|------------------------------------------------------------------------------|
| **Daily**      | Recurring items. Checkboxes reset automatically each day at a time you choose (midnight by default). Completed items are hidden until you choose **Show completed**. |
| **All Tasks**  | The primary task list.                                                       |
| **Long Term**  | Larger efforts kept separate from the primary list.                          |
| **Waiting On** | Items blocked on someone else. Displays elapsed wait time, highlighted amber at 3 days and red at 7 days by default (adjustable). |

### Features

- **Adding tasks**: All Tasks, Waiting On, and Long Term share one add form, opened with
  each section's **+ Task** button: description, priority, due date, hide-until date, tags,
  and subtasks. In All Tasks, the **Waiting on** and **Long term task** checkboxes send the
  new task straight to that section. Daily tasks are added with the **+** in their header.
- **Moving tasks between sections**: The edit dialog (pencil icon) has the same **Waiting
  on** and **Long term task** checkboxes; a task can be in only one of the two.
- **Priorities**: Critical, High, Medium, and Low, with configurable colors. Click a
  task's priority chip to cycle through levels.
- **Subtasks**: Each subtask supports its own due date. A parent task reflects the most
  urgent status among its subtasks (overdue, due today, or due tomorrow).
- **Due dates and snoozing**: Tasks can be hidden until a chosen date. Hidden tasks are
  collapsed behind a "show hidden" link rather than removed.
- **Tags**: Define custom tags under Settings → Tags and filter the list by tag. The Tag
  filter lists every defined tag, including ones not yet assigned to a task, and updates
  as soon as tags are added or removed.
- **Search**: Live filtering across task text, notes, and tags.
- **Drag and drop**: Reorder tasks within a section or move them between sections. A
  highlighted line shows exactly where the task will land, and a section the task will
  move into is outlined with a "Move to …" label. Anywhere in a section counts as a drop
  zone, including its header and the space below the last task. Reordering switches the
  sort mode to Default so manual ordering is preserved; when sorted by Priority, the task
  stays within its priority group.
- **Notes and links**: URLs in task text are converted to clickable links automatically.
- **Analytics**: Charts for completion trends, priority distribution, and the age of open
  tasks.
- **Themes**: Ten built-in themes in light/dark pairs: Meadow / Forest (green), Sky / Ocean
  (blue), Fire / Ember (orange), Lavender / Grape (purple), and Rose / Ruby (pink-red).
  Text colors are adjusted automatically so every theme meets a 4.5:1 contrast ratio.
  Meadow uses dark green header text on a slightly lighter header bar.
- **Display settings**: Settings → Display has three sections: **Theme** (Light / Dark and
  the theme swatches), **Font**, and **Colors**. The Show completed and Show upcoming hidden
  tasks checkboxes are under Settings → General → Display.
- **Fonts and text size**: Settings → Display → Font picks the font (System default, Arial,
  Verdana, Tahoma, Trebuchet MS, Calibri, Georgia, Times New Roman, Garamond, Consolas, Comic Neue,
  or OpenDyslexic; the list shows each font in its own style) and sets two sizes in 1px
  steps, with a live preview: task text (10–28px, default 15px; subtasks are 2px smaller)
  and the section headers such as All Tasks (9–20px, default 12px). Comic Neue and
  OpenDyslexic are built in; the rest come with the computer (Garamond comes with
  Microsoft Office; without it, Garamond falls back to a similar serif such as Georgia).
- **Comic Neue**: A casual, handwriting-style font, a cleaner take on Comic Sans. Its
  Regular and Bold weights are built into `TaskRabbit.html` (about 58 KB) so it works
  offline on any device. Comic Neue is by The Comic Neue Project Authors, from
  https://github.com/crozynski/comicneue, and is used under the SIL Open Font License 1.1;
  the copyright notice and license text are included at the top of the stylesheet in
  `TaskRabbit.html`.
- **OpenDyslexic**: A font designed for readers with dyslexia, with weighted letter
  bottoms that help keep letters from flipping or swimming. It is built into
  `TaskRabbit.html` (about 140 KB) so it works offline on any device. OpenDyslexic is by
  Abbie Gonzalez, from https://github.com/antijingoist/opendyslexic, and is used under the
  SIL Open Font License 1.1; the copyright notice and license text are included at the top
  of the stylesheet in `TaskRabbit.html`.
- **Colorblind mode**: The first checkbox in Settings → Display → Colors switches priority
  and due-date colors to the Okabe-Ito palette, which stays distinct for red-green and
  blue-yellow colorblindness.
- **Priority colors**: Settings → Display → Colors → Priority sets each priority's color.
- **Due date colors**: Overdue due dates are red. Settings → Display → Colors → Due dates
  sets how many days ahead a due date turns orange and gold (default: orange when due
  today, gold when due tomorrow). This applies to task and subtask due dates and the
  subtask summary chip. Unchecking **Color due dates** shows all due dates in the theme's
  accent color instead.
- **Daily reset time**: Settings → Daily Tasks → Reset Time picks when daily tasks reset,
  in 15-minute steps (default 12:00 AM). Changing it never clears checkmarks right away;
  the next reset happens at the new time.
- **Date and time format**: Settings → General → Date & Time. **Date format** picks the
  order (month day year, day month year, or year month day), written (Dec 16, 2026) or in
  numbers (12/16/2026). **Separator** applies to the number formats: Standard (slashes,
  but dashes for year-first: 2026-12-16), Slashes, Dashes, or Dots (16.12.2026). The
  format applies to due dates, hide-until dates, the date in the top bar, and analytics.
  Dates in the current year leave the year off. **Clock** picks a 12-hour (4:00 PM) or
  24-hour (16:00) clock.
- **Age chip colors**: Each task shows how old it is (Waiting On: how long it has been
  waiting). Settings → Display → Colors → Age chips sets, in days, when that chip turns amber
  and then red, separately for All Tasks, Long Term, and Waiting On (default 3 and
  7 days). Red can never come before amber. Unchecking **Color age chips** turns the
  amber and red off everywhere; the chips then show each task's age in the theme's
  accent color, shaded to stay readable.
- **Responsive layout**: Three columns on large screens, a tighter three-column layout on
  laptop-size screens (1600px and below), and a single column below 900px.
- **Clear completed**: Records completed tasks for analytics, removes them from the list,
  and plays a short confetti animation in the complementary color of the current theme.
  The animation can also be triggered at any
  time by clicking the `/) /)` icon next to the title. If a `rabbit.png` sprite sheet
  (1600×1600, 3×3 grid of running frames) sits in the same folder as `TaskRabbit.html`,
  rabbits carrying encouraging banners run across the screen as well. The sprite is not
  included in this repository.
- **Multi-tab synchronization**: Open tabs stay in sync, and storage is re-read every 30
  seconds so tasks added through the hotkey appear automatically.

---

## Data Storage and Backups

Task data is stored in the browser's `localStorage` under the key `taskmanager_v3`. As a
result, data is specific to:

- **the browser** in which it was created (data in Chrome is not visible in Firefox), and
- **the device** on which it was created (data does not travel with `TaskRabbit.html`).

Copying `TaskRabbit.html` to another device transfers the application but not the tasks.
Clearing browser site data will also remove them.

**Regular backups are strongly recommended.**

1. Open Settings (gear icon) → **Backup** to download `taskrabbit-backup-YYYY-MM-DD.json`.
2. Store the backup file in a durable location, such as cloud storage or a private
   repository.
3. To restore on another device, open `TaskRabbit.html` → Settings → **Restore** and select the
   backup file.

Backups are lossless. They include tasks, daily items, tags, daily ordering, the
completion log used by analytics, the selected theme, custom priority colors, and the
colorblind mode setting.
Restoring **replaces** all existing data, so create a backup before restoring into an
installation that already contains tasks.

A monthly backup schedule is sufficient for most use.

---

## Quick-Add Hotkey (Windows, Optional)

`quickadd.ahk` registers a global `Alt+A` hotkey. It opens a small window at the cursor
where a task can be entered along with its destination, priority, and tag; `Ctrl+Enter`
saves it. The script passes the task to `TaskRabbit.html` through URL parameters in an
off-screen browser window, which saves the task and closes itself (see
`handleSilentAdd`).

### Setup

1. Install [AutoHotkey v2](https://www.autohotkey.com/). Version 1 is not supported.
2. Keep `quickadd.ahk` in the same directory as `TaskRabbit.html`.
3. Run `quickadd.ahk`. To start it automatically at login, place a shortcut to it in
   `shell:startup`.

### Notes

- The script uses Chrome when available and falls back to Microsoft Edge. If neither is
  installed, it displays a message. To use another browser, edit `ResolveBrowser()`.
- Tag options in the hotkey window come from the `TAG_CHOICES` list at the top of the
  script. This list is not synchronized with the application's tags and must be updated
  separately.
- On macOS and Linux this file is not needed. Tasks can be added with the `+ Task`
  button.

---

## Portability

**Application only:** Copy `TaskRabbit.html` to any location and open it. Include a backup
file to bring existing tasks along.

**Full project:** Copy `TaskRabbit.html`, `README.md`, `quickadd.ahk`, and `LICENSE`, plus
`rabbit.png` if you have one.

Task data is never stored in the project folder. Use the Backup feature to move it between
devices.

The `.gitignore` excludes `Backups/` and `taskrabbit-backup-*.json` so that personal task
data cannot be committed accidentally. It also excludes `rabbit.png`, which stays local.

---

## Development

The application is written in vanilla JavaScript with no build step, dependencies, or
framework. Edit `TaskRabbit.html` in any text editor and reload the browser to see changes.
Committing before making changes is recommended, as the file is large (about 165 KB).

State changes follow a single pattern throughout the code: **update the `S` object, call
`saveState()`, then call the relevant `rerender*` function.**

### Code Map

| Area                                      | Location in `TaskRabbit.html`                              |
|-------------------------------------------|------------------------------------------------------------|
| Responsive layout breakpoints             | `@media (max-width: 1600px)` ~73, `(max-width: 900px)` ~81 |
| Data model                                | `let S = {` (~line 438)                                    |
| Storage key, load/save, schema migrations | `KEY` ~435, `loadState` ~476, `saveState` ~499             |
| Themes and colors                         | `THEMES` and `THEME_META` ~526                             |
| Colorblind palette                        | `PRIORITY_COLORBLIND` ~546                                 |
| Readable text colors (contrast)           | `readableOn`, `applyReadableColors` ~618                   |
| Fonts and text sizes                      | `FONT_SIZES`, `setFontSize`, `FONT_FAMILIES` ~579          |
| Age chip color thresholds                 | `ageThresholds`, `waitingAgeStyle` ~779                    |
| Snooze / hidden-until logic               | `isHidden` ~769                                            |
| Tag filter                                | `renderTagFilter`, `refreshTagFilter` ~781                 |
| Sort order                                | `sortedTasks` ~814                                         |
| Drag and drop                             | `dragstart` / `dragover` / `dragend` listeners ~839–990    |
| Daily reset and reset time                | `dailyDay`, `checkDailyReset` ~1161                      |
| Due-date chip colors                      | `dueThresholds`, `dueColorForDays` ~830                  |
| Date formats                              | `DATE_FORMATS`, `fmtDateObj` ~804                       |
| Page layout and header                    | `render` ~1014                                             |
| Daily list and Show completed             | `dailyListHtml` ~1262                                      |
| Task row rendering                        | `renderTaskItem` ~1301                                     |
| Add-task forms (all three sections)       | `renderAddForm` ~1454, `submitAddForm` ~1594               |
| Celebration messages                      | `FLAIR_MESSAGES` ~1686                                     |
| Confetti animation and colors             | `themeConfettiColors` ~1730, `launchConfetti` ~1746        |
| Optional rabbit animation                 | `launchRabbit` ~1842                                       |
| Completing a task                         | `toggleTask` ~1929                                         |
| Clear completed and celebration           | `clearDone` ~1982                                          |
| Daily items                               | `addDaily` ~2205, `toggleDaily` ~2225                      |
| Edit dialog                               | `openEditModal` ~2287, `saveEdit` ~3250                    |
| Settings                                  | `openSettingsModal` ~2361                                  |
| Backup and restore                        | `backupTasks` ~2577, `restoreBackup` ~2607                 |
| Analytics (hand-drawn SVG charts)         | `openAnalyticsModal` ~2685, `renderAnalyticsContent` ~2693 |
| Hotkey quick-add handling                 | `handleSilentAdd` ~3274                                    |

Line numbers are approximate. Searching by function name is more reliable.

**Adding a field to `S`:** add it to the `S` literal, the key list in `loadState`, and the
object in `saveState`, or it will not persist. To include it in backups, also update
`backupTasks` and `restoreBackup`.

---

## Design Decisions

The following features were considered and intentionally left out:

- **Built-in timer.** Outside the scope of a task list.
- **Automatic file backups.** Browsers cannot write to disk without user action, so
  backup remains a manual step.
- **Cross-platform quick-add.** This would require a background application for each
  operating system. On macOS, a Shortcuts or Automator action that opens
  `TaskRabbit.html?add=1&text=...` would provide the same behavior.
- **Sync between devices.** Backup and restore serve as the sync mechanism by design.
  Without a server, there is nothing to host, maintain, or pay for, and no risk of losing
  access.


---

## License

Released under the [MIT License](LICENSE). The embedded Comic Neue and OpenDyslexic fonts
are not covered by the MIT License; they remain under the SIL Open Font License 1.1, whose
text is included with each font in `TaskRabbit.html`.
