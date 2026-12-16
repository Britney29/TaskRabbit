# TaskRabbit

A task manager that is **one HTML file**. No install, no account, no server, no
internet, no AI. Open it in a browser and it works — on Windows, Mac, Linux, or a
phone, forever.

---

## The files that matter

| I want to...                              | Use                                          |
|-------------------------------------------|----------------------------------------------|
| **Use the app**                           | Open `tasks.html`                            |
| **Add tasks without leaving what I'm doing** | Run `quickadd.ahk`, then press `Alt+A` (Windows only, optional) |

`tasks.html` is completely self-contained — the interface, all the code, and even the
rabbit animation are baked into that one file. You can email it to yourself, put it on a
USB stick, or drop it in cloud storage and it still works.

`rabbit.png` is kept in this folder as the **source** for the animation sprite, but the app
does not read it at runtime. You never need to ship it.

---

## Everyday use

Bookmark `tasks.html` (or pin it as a browser tab). The app has four sections:

| Section       | What goes there                                                              |
|---------------|------------------------------------------------------------------------------|
| **Daily**     | Recurring things. Every checkbox auto-unchecks at the start of a new day.     |
| **All Tasks** | The main list.                                                               |
| **Long Term** | Bigger efforts that shouldn't clutter the main list.                          |
| **Waiting On** | Things blocked on someone else. Shows how long you've been waiting, and turns amber at 4 days and red at 8. |

### Features
- **Priorities** — Critical / High / Medium / Low, with colors you can change in Settings.
  Click a task's priority chip to cycle it.
- **Subtasks** with their own due dates. A parent shows the worst status among its subtasks
  (overdue / today / tomorrow).
- **Due dates & snooze** — hide a task until a chosen date; hidden tasks are collapsed
  behind a "show hidden" link instead of disappearing.
- **Tags** — define your own in Settings → Tags, then filter by them.
- **Search** — matches task text, notes, and tags. Live, as you type.
- **Drag and drop** — reorder within a section, or drag a task *between* sections (main ↔
  waiting ↔ long term). Dragging switches sorting to Default so your manual order sticks.
- **Notes and auto-linked URLs** — paste a link into a task and it becomes clickable.
- **Analytics** (the bar-chart button) — completion trends, priority mix, and how old your
  open tasks are getting.
- **Themes** — seven of them, light and dark (Forest, Ocean, Sunset, Lavender, Midnight,
  Dark Forest, Dark Ocean).
- **Clear completed** — logs what you finished (for analytics) then removes it. You get
  confetti and a rabbit. Click the `/) /)` next to the title any time you want the rabbit
  without earning it.
- **Multi-tab safe** — two open tabs stay in sync, and the app re-reads storage every 30
  seconds so tasks added by the hotkey show up on their own.

---

## ⚠️ Where your data lives — the one thing that can bite you

Your tasks are stored in **the browser's localStorage**, under the key
`taskmanager_v3`. That means they are tied to:

- **that browser** (Chrome tasks are invisible to Firefox), and
- **that machine** (they do not travel with `tasks.html`).

Copying `tasks.html` to a new laptop gets you the *app*, not your *tasks*. Clearing
browsing data or "site data" can wipe them.

**So: use the Backup button.**

1. Settings (gear) → **Backup** → saves `taskrabbit-backup-YYYY-MM-DD.json`.
2. Keep that file somewhere real — cloud storage, a personal repo, anywhere but this
   machine only.
3. On a new machine: open `tasks.html` → Settings → **Restore** → pick that file.

A backup is lossless: tasks, daily items, tag list, daily ordering, the completed-task log
that powers analytics, your theme, and your custom priority colors. Restoring **replaces**
everything currently in the app, so back up before you restore into a populated app.

Do this on a schedule you'll actually keep. Monthly is plenty.

---

## The quick-add hotkey (Windows only, optional)

`quickadd.ahk` gives you `Alt+A` from anywhere: a small popup appears at your cursor, you
type a task, pick a destination / priority / tag, hit `Ctrl+Enter`, and it's saved. It works by
opening `tasks.html` off-screen with URL parameters; the page saves the task and closes
itself (see `handleSilentAdd`).

**Setup**
1. Install [AutoHotkey **v2**](https://www.autohotkey.com/) — v1 will not run this script.
2. Keep `quickadd.ahk` in the same folder as `tasks.html`.
3. Double-click `quickadd.ahk`. To start it automatically, put a shortcut to it in
   `shell:startup`.

**Notes**
- It uses Chrome if installed, and falls back to Edge. If you have neither, it tells you
  instead of failing silently — edit `ResolveBrowser()` to point at another browser.
- The popup's tag dropdown is the `TAG_CHOICES` list near the top of the file. It does
  **not** read the app's tag list automatically, so update both when you change your tags.
- **On Mac or Linux, ignore this file entirely.** The app is fully usable without it; add
  tasks with the `+ Add Task` button.

---

## Taking this with you

**Option A — just take the app.** Copy `tasks.html` anywhere and open it. That's the whole
product. Take a Backup JSON along if you want your existing tasks.

**Option B — take the folder.** Copy all of it: `tasks.html`, `README.md`, `quickadd.ahk`,
and `rabbit.png` (the sprite source, only needed if you ever want to change the animation).
Keep it in at least two places — cloud storage and a USB stick, say.

Your task data is *not* in this folder and never travels with it. That's what the Backup
button is for; see the data section above.

This folder is a git repo, so `git log` and `git checkout` are available as your undo.

The `.gitignore` excludes `Backups/` and `taskrabbit-backup-*.json`, so task data cannot
be committed by accident.

---

## How to modify this yourself

Everything is in `tasks.html`: vanilla JavaScript, no build step, no dependencies, no
framework. Edit it in any text editor, save, refresh the browser.

**Before you edit it, keep a copy** — `cp tasks.html tasks.html.bak`. There's no undo
otherwise, and one stray character in a 1.4 MB file is miserable to find. (Putting the
folder in git is the nicer version of this.)

The pattern throughout is: **mutate the `S` object → call `saveState()` → call a
`rerender*` function.** That's it. Once you see that, the rest reads easily.

| What you want to change                    | Where to look (`tasks.html`)                     |
|--------------------------------------------|--------------------------------------------------|
| The shape of your data                     | `let S = {` — line ~405                          |
| Storage key, load/save, schema migrations  | `KEY` ~402, `loadState` ~442, `saveState` ~465    |
| Colors / add a theme                       | `THEMES` and `THEME_META` ~489                    |
| Sort order rules                           | `sortedTasks` ~642                                |
| Snooze / "hidden until" logic              | `isHidden` ~622                                   |
| Daily reset behavior                       | `checkDailyReset` ~798                            |
| The whole page layout and header           | `render` ~817                                     |
| How one task row looks                     | `renderTaskItem` ~1168                            |
| The add form                               | `openAddForm` ~1298, `addTask` ~1683              |
| Checking a task off                        | `toggleTask` ~1713                                |
| Clear-completed + the celebration          | `clearDone` ~1784                                 |
| Daily items                                | `addDaily` ~2068, `toggleDaily` ~2088             |
| The edit dialog                            | `openEditModal` ~2150                             |
| Settings screen                            | `openSettingsModal` ~2218                         |
| Backup / restore                           | `backupTasks` ~2406, `restoreBackup` ~2434        |
| Analytics charts (hand-drawn SVG)          | `openAnalyticsModal` ~2510, `renderAnalyticsContent` ~2518 |
| Drag and drop between sections             | the `dragstart` / `dragover` / `dragend` listeners ~667–790 |
| Celebration messages                       | `FLAIR_MESSAGES` ~1472                            |
| The rabbit animation                       | `launchRabbit` ~1595                              |
| Hotkey quick-add handling                  | `handleSilentAdd` ~3101                           |

Line numbers drift as you edit — search for the function name instead.

**If you add a field to `S`,** add it in three places or it won't persist: the `S` literal,
the key list in `loadState`, and the object in `saveState`. If it's worth keeping, add it to
`backupTasks` and `restoreBackup` too.

### Regenerating the rabbit sprite

`rabbit.png` is a 1600×1600 sprite sheet, a 3×3 grid of 9 frames, inlined into `tasks.html`
as a base64 data URI (the `RABBIT_SPRITE` line near the top, ~line 396). If you replace
`rabbit.png`, re-inline it:

```bash
# Node (any OS)
node -e "const f=require('fs');const b=f.readFileSync('rabbit.png').toString('base64');let h=f.readFileSync('tasks.html','utf8');h=h.replace(/(const RABBIT_SPRITE = 'data:image\/png;base64,)[^']*/, '\$1'+b);f.writeFileSync('tasks.html',h)"
```

```powershell
# PowerShell (Windows)
$b = [Convert]::ToBase64String([IO.File]::ReadAllBytes("rabbit.png"))
$h = Get-Content tasks.html -Raw
$h = $h -replace "(const RABBIT_SPRITE = 'data:image/png;base64,)[^']*", ('$1' + $b)
Set-Content tasks.html -Value $h -Encoding utf8
```

Keep the grid 3×3, or update `COLS` / `ROWS` / `IMG_SIZE` in `launchRabbit`.

---

## Deliberately not built

Ideas that were considered and left out, so future-you doesn't wonder whether they're hiding
somewhere:

- **A built-in timer.** An earlier version of the hotkey script had an `Alt+S` shortcut
  pointing at a timer screen that was never actually written — it just opened a blank
  window. That dead hotkey has been removed.
- **Auto-backup to a file.** A browser page can't silently write to disk, so backup stays a
  button you press.
- **A cross-platform quick-add.** Would need a real background app per OS. On Mac, a
  Shortcuts/Automator action opening `tasks.html?add=1&text=...` would work the same way if
  you ever want it.
- **Sync between machines.** Backup → Restore is the sync story, on purpose: no server means
  nothing to maintain, pay for, or lose access to.

