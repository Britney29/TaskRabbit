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
| **Daily**      | Recurring items. Checkboxes reset automatically at the start of each day.     |
| **All Tasks**  | The primary task list.                                                       |
| **Long Term**  | Larger efforts kept separate from the primary list.                          |
| **Waiting On** | Items blocked on someone else. Displays elapsed wait time, highlighted amber at 4 days and red at 8 days. |

### Features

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
- **Themes**: Seven built-in themes: Forest, Ocean, Sunset, Lavender, Midnight, Dark
  Forest, and Dark Ocean. Text colors are adjusted automatically so every theme meets
  a 4.5:1 contrast ratio.
- **Colorblind mode**: Settings → Display → Colorblind Mode switches priority and due-date
  colors to the Okabe-Ito palette, which stays distinct for red-green and blue-yellow
  colorblindness.
- **Adjustable text size**: Settings → Display → Task Font Size sets the size of task text
  in 1px steps (10–28px, default 15px) with a live preview. Subtasks are 2px smaller.
- **Responsive layout**: Three columns on large screens, a tighter three-column layout on
  laptop-size screens (1600px and below), and a single column below 900px.
- **Clear completed**: Records completed tasks for analytics, removes them from the list,
  and plays a short confetti animation. The animation can also be triggered at any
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
completion log used by analytics, the selected theme, and custom priority colors.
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
Committing before making changes is recommended, as the file is large (about 150 KB).

State changes follow a single pattern throughout the code: **update the `S` object, call
`saveState()`, then call the relevant `rerender*` function.**

### Code Map

| Area                                      | Location in `TaskRabbit.html`                              |
|-------------------------------------------|------------------------------------------------------------|
| Responsive layout breakpoints             | `@media (max-width: 1600px)` ~73, `(max-width: 900px)` ~81 |
| Data model                                | `let S = {` (~line 438)                                    |
| Storage key, load/save, schema migrations | `KEY` ~435, `loadState` ~475, `saveState` ~498             |
| Themes and colors                         | `THEMES` and `THEME_META` ~524                             |
| Task font size                            | `TASK_FONT_DEFAULT`, `setTaskFontSize` ~545                |
| Tag filter                                | `renderTagFilter`, `refreshTagFilter` ~696                 |
| Sort order                                | `sortedTasks` ~729                                         |
| Snooze / hidden-until logic               | `isHidden` ~684                                            |
| Daily reset                               | `checkDailyReset` ~910                                     |
| Page layout and header                    | `render` ~929                                              |
| Task row rendering                        | `renderTaskItem` ~1216                                     |
| Add-task form                             | `openAddForm` ~1346, `addTask` ~1538                       |
| Completing a task                         | `toggleTask` ~1814                                         |
| Clear completed and celebration           | `clearDone` ~1867                                          |
| Daily items                               | `addDaily` ~2090, `toggleDaily` ~2110                      |
| Edit dialog                               | `openEditModal` ~2172                                      |
| Settings                                  | `openSettingsModal` ~2246                                  |
| Backup and restore                        | `backupTasks` ~2453, `restoreBackup` ~2482                 |
| Analytics (hand-drawn SVG charts)         | `openAnalyticsModal` ~2559, `renderAnalyticsContent` ~2567 |
| Drag and drop                             | `dragstart` / `dragover` / `dragend` listeners ~754–901    |
| Celebration messages                      | `FLAIR_MESSAGES` ~1601                                     |
| Confetti animation                        | `launchConfetti` ~1631                                     |
| Optional rabbit animation                 | `launchRabbit` ~1727                                       |
| Hotkey quick-add handling                 | `handleSilentAdd` ~3148                                    |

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

Released under the [MIT License](LICENSE).
