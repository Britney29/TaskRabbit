; TaskRabbit — Quick Add (AutoHotkey v2, Windows only)
; Alt+A → small native popup at the cursor. No browser window to look at:
; the task is handed to TaskRabbit.html via URL params, which saves it and closes itself.
;
; Requires AutoHotkey v2 (https://www.autohotkey.com/). Keep this file in the same
; folder as TaskRabbit.html. This file is entirely optional — the app works without it.

#SingleInstance Force

TasksFile := StrReplace(A_ScriptDir . "\TaskRabbit.html", "\", "/")

; Chrome is preferred (its --app mode gives a chromeless window), Edge is the
; fallback so this keeps working on a machine without Chrome installed.
BrowserExe := ResolveBrowser()

; Tags offered in the popup. Keep this list in sync with the app's own tag list
; (Settings → Tags) — this dropdown does not read it automatically.
TAG_CHOICES := ["", "Work", "Home", "Errands", "Admin", "Someday"]

!a:: {
  MouseGetPos(&mx, &my)

  g := Gui("+AlwaysOnTop -SysMenu +Border", "Add Task")
  g.SetFont("s10", "Segoe UI")
  g.BackColor := "FFFFFF"
  g.MarginX := 10
  g.MarginY := 10

  txt := g.Add("Edit", "x10 y10 w280 h52 vTaskText")

  g.Add("Text",        "x10  y72 w20",  "To")
  dest := g.Add("DropDownList", "x32 y69 w110 vDest", ["Main", "Waiting"])
  dest.Value := 1

  g.Add("Text",        "x150 y72 w20", "Pri")
  pri := g.Add("DropDownList", "x172 y69 w118 vPriority", ["None", "Urgent", "High", "Medium", "Low"])
  pri.Value := 1

  g.Add("Text",        "x10  y99 w30", "Tags")
  tags := g.Add("DropDownList", "x44 y96 w246 vTags", TAG_CHOICES)
  tags.Value := 1

  addBtn    := g.Add("Button", "x10  y126 w185 h24", "Add  (Ctrl+Enter)")
  cancelBtn := g.Add("Button", "x202 y126 w88  h24", "Cancel (Esc)")

  addBtn.OnEvent("Click",  DoAdd)
  cancelBtn.OnEvent("Click", (*) => g.Destroy())
  g.OnEvent("Escape", (*) => g.Destroy())

  ; Position near cursor, keep on screen
  WinW := 302, WinH := 162
  x := Max(10, mx - WinW // 2)
  y := Max(10, my - 20)
  g.Show("x" x " y" y " w" WinW " h" WinH)
  txt.Focus()

  ; Ctrl+Enter adds, while this popup is the active window.
  ;
  ; This used to be Shift+A, which could not work: a hotkey registered with
  ; HotIfWinActive fires anywhere in the window INCLUDING inside the text box, so
  ; Shift+A never reached the Edit control. You could not type a capital A -- and
  ; since almost every task starts with one, pressing it submitted an empty form
  ; instead of typing. Ctrl+Enter is the usual "send this text box" key and collides
  ; with nothing you would type.
  HotIfWinActive("ahk_id " . g.Hwnd)
  Hotkey "^Enter", (*) => DoAdd()
  HotIfWinActive()

  DoAdd(*) {
    saved := g.Submit()
    text  := Trim(saved.TaskText)
    if (text = "") {
      txt.Focus()
      return
    }
    if (BrowserExe = "") {
      g.Destroy()
      return
    }
    destVal := (saved.Dest = "Waiting") ? "waiting" : "main"
    priMap  := Map("None","", "Urgent","urgent", "High","high", "Medium","medium", "Low","low")
    priVal  := priMap.Has(saved.Priority) ? priMap[saved.Priority] : ""
    tagsVal := Trim(saved.Tags)

    url := "file:///" . TasksFile . "?add=1&text=" . UriEncode(text) . "&dest=" . destVal . "&priority=" . priVal
    if (tagsVal != "")
      url .= "&tags=" . UriEncode(tagsVal)
    ; Open off-screen — TaskRabbit.html silently saves and closes itself
    Run '"' BrowserExe '" --app="' url '" --window-size=1,1 --window-position=-32000,-32000 --no-first-run'
    g.Destroy()
  }
}

; Returns the full path to Chrome, else Edge, else "" (with a warning).
; Reads the App Paths registry key so this works even when the browser is not on PATH.
ResolveBrowser() {
  for exe in ["chrome.exe", "msedge.exe"] {
    p := ""
    try {
      p := Trim(RegRead("HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\" . exe), ' "')
    } catch {
      ; RegRead throws when the key is absent — fall through to the next browser.
      continue
    }
    if (p != "" && FileExist(p))
      return p
  }
  MsgBox("Quick Add could not find Chrome or Edge.`n`nAdd a task directly in TaskRabbit.html instead, or edit ResolveBrowser() in quickadd.ahk to point at your browser.", "TaskRabbit Quick Add", "Icon!")
  return ""
}

UriEncode(str) {
  result := ""
  Loop Parse, str {
    c := A_LoopField
    if RegExMatch(c, "[A-Za-z0-9\-_.~ ]")
      result .= (c = " ") ? "+" : c
    else {
      utf8 := Buffer(4)
      n := DllCall("WideCharToMultiByte", "uint", 65001, "uint", 0, "str", c, "int", -1,
                   "ptr", utf8, "int", 4, "ptr", 0, "ptr", 0) - 1
      Loop n
        result .= Format("%{:02X}", NumGet(utf8, A_Index - 1, "uchar"))
    }
  }
  return result
}
