# Tray Panel: design notes

Mockup: `tray-panel.html`, beside this file. Task: owner, 2026-12-03 12:14 CST. The app is pinned to
the taskbar, and a click only opens the board in the browser: "I want something richer, design it
please." Designer kind: informed.

Deep links: `#s=<state>`, plus `t=light|dark` and `hide=<option,...>`. `labels=0` hides the
Today and New labels. With no `t`, the page follows the system theme. `#s=all` shows every state.
States: `today`, `panel`, `preview`, `hints`, `fill`, `undo-done`, `undo-partial`, `undo-ended`,
`undo-none`, `pause-menu`, `paused`, `badge`, `meet-call`, `meet-unknown`, `meet-none`, `laptop`,
`running`, `error`, `pinclick`, `jump`, `appwin`.
Option keys for `hide`: `map`, `preview`, `setupmark`, `hints`, `meeting`, `pause`, `badge`, `fill`,
`pinpanel`, `jump`, `appwin`. Each option has a switch on the page that hides it.

Focus ids for the waiting page: `today-menu`, `panel`, `panel-map`, `panel-undo`, `panel-preview`,
`panel-hints`, `panel-fillopt`, `undo-done`, `undo-partial`, `undo-ended`, `undo-none`, `panel-pmenu`,
`panel-paused`, `badge-tip`, `meet-call`, `meet-unknown`, `meet-none`, `panel-running`,
`panel-err`, `panel-pinned`, `jump-list`, `app-window`.

Size: `layout.py devices` gives no device list for this repo (`unknown`), so the panel is drawn at
100 % display scale, 360 px wide (the width of Windows 11's own quick settings), on a 720 px desk
corner. The panel uses `app.html`'s colour tokens and the system font; Windows' own chrome
(taskbar, jump list) uses `--win-*` values that approximate Windows 11, as in `run-undo.html`.

Feasibility words: **measured** means read in this repo's code, or run. **Unmeasured** means a
Windows or .NET fact the builder must prove on this machine first.

## Sources read

- `tray.ps1`: `$menu` (the right-click menu), `add_DoubleClick` (opens the board), `Open-App`,
  `Apply-Scene`, `Invoke-RunUndo`, `Invoke-Link` and `$linkOk`, `Offer-Scene`, `Read-Monitors`,
  the 1 s `$timer` tick, `Get-ActiveId`.
- `install.ps1`: the Start shortcut `Tile Windows.lnk` runs `tray.ps1 -Open` and carries
  `$TileAppId`.
- `app.html`: the rail card (`.card`, `.live` "On screen"), the setup strip (`plugName`), the
  Fill Empty Cells switch (`fillSw`, one `fill` per scene layout, `fill.mon`), the held layout
  (the `fill.held` comment near line 1584).
- `tile.ps1` header: `-Json` returns `{placed, missing, left}`; `left[].why` can be
  "Its screen is unplugged".
- `README.md` agenda.json: start, end, attendees, teams, showAs. No title.
- Decisions `app-direction`, `run-undo`, `triggers`, `monitor-setups`, `button-case`,
  `fill-controls`.

## Choices

1. **A left click on the tray icon opens a quick panel.** Today a single left click does nothing.
   Gain: the most used acts (apply a scene, undo, see the setup) take one click and no browser.
   Loss: none seen. Pick: yes. Alternatives: keep the menu only. Feasibility: WinForms
   `NotifyIcon.MouseClick` with `MouseButtons.Left` (unmeasured on this machine). Windows 11's own
   tray icons (sound, network) open a flyout on a left click, so this matches what people expect.
   Departs from: `tray.ps1`, where a single left click does nothing.

2. **The double-click goes.** The first click of a double-click also fires `MouseClick`, so a
   double-click would flash the panel and then open the board. Pick: drop `add_DoubleClick`; the
   panel's Open Tile Windows is one more press. Gain: one clear meaning per click. Loss: a habit
   (double-click to open the board) changes. Alternative: hold the panel back for
   `SystemInformation.DoubleClickTime` (about 500 ms) and open the board on a second click; every
   panel open then lags by that much. Departs from: `tray.ps1` `add_DoubleClick({ Open-App })`.
   Owner grant: yes.

3. **Where it opens and closes.** Bottom right, above the taskbar, right-aligned to the screen's
   working area, the same place for every icon position. Gain: always in the same place, even when
   the icon is in the hidden-icons flyout (Windows 11's default for a new icon). Loss: it may sit
   away from the icon when the icon is pinned far left in the tray. Alternative: anchor to the icon
   with `Shell_NotifyIconGetRect` (unmeasured; it gives no useful rect while the icon is in the
   overflow). It closes on a click away (`Deactivated`), on Esc, and on a second click on the icon.
   It stays open after an apply or Undo, so the answer shows where the press was
   (`ux-answer-at-press`). Pick: bottom right.

4. **Built as a WPF window in the tray process.** Borderless, with a 1 px edge, 8 px corners and a
   shadow; it follows the Windows light or dark app theme from `AppsUseLightTheme` in HKCU
   `...\Themes\Personalize` (a read, which the MSIX redirect does not affect). Gain: the tray already
   holds every fact the panel shows (the Undo record lives only in its memory), so the panel reads
   them with no server call; it opens fast because the process is running. Loss: a second UI
   toolkit beside WinForms in one process. Alternatives: a WinForms owner-drawn form (no
   per-monitor DPI layout, harder corners); WebView2 showing a page (the runtime is on Windows 11,
   but its SDK DLLs are not, so the app would ship them); an Edge `--app` window (one to two
   seconds to open, and it is not a flyout). Feasibility (all unmeasured): a WPF `Window` shown from
   the WinForms message loop needs `ElementHost.EnableModelessKeyboardInterop` for typing and Tab;
   Windows 11 rounded corners by `DwmSetWindowAttribute` 33; Mica by attribute 38. Pick: WPF with a
   solid `--panel` fill; Mica only if it proves clean.

5. **Type and colour.** The system font (Segoe UI Variable) and the board's colour roles: blue for
   acts, ink for the selected thing, amber for attention (`.live` "On screen", the paused strip).
   Gain: no font files to ship; matches the house rule that app chrome uses the system font.
   Loss: the board's Sora and Bricolage do not carry into the panel. Alternative: ship both fonts
   with the app and load them in WPF. Pick: system font. Departs from: `app.html`, which loads Sora
   and Bricolage from Google Fonts.

6. **The setup map.** The top of the panel draws the plugged-in monitors to scale, with names, and
   the on-screen scene's cells inside them; the chip in the header names the setup ("Desk").
   Pointing at a scene, or moving focus to it, draws that scene's cells in blue dashes before the
   press (option `preview`). Gain: the panel speaks the board's language (the spatial canvas,
   decision `app-direction`), and a preview prevents a wrong press. Loss: about 120 px of height.
   Data: monitors from the last good `Read-Monitors` (`$plugged`, in memory); cells from
   `config.json` layouts for the setup key (`Get-TileLayoutEntry`). No `tile.ps1` run on open
   (measured: both are read in `tray.ps1` today). The map shows cells, not window names, since the
   layout does not know which window fills each cell. Free Layout areas draw as their rects
   (unmeasured in the panel). Alternatives: a text line "Desk: Laptop, Ultrawide, Portrait"; no
   setup line at all. Pick: map with preview.

7. **Scenes as two columns of tiles.** Every scene, in rail order; one press applies it, exactly
   as the menu's Apply Scene does today ("from the tray"), with the same run toast and Undo
   (decision `run-undo`). The on-screen scene has the ink border and the board's amber
   "On screen" mark. A small monitor mark (option `setupmark`) shows the scene set by "Use This
   Scene on This Setup" for the plugged-in setup; its words are its title and label. Gain: seven
   scenes fit in four rows; no menu to open. Loss: no Edit or rename here; that stays on the board.
   Alternative: a one-column list. Pick: tiles. A press needs no confirm: the Undo row above shows
   the new run at once, so a wrong press is one more press away from fixed.

8. **No trigger hint under each tile (option `hints`, drawn so it can be judged).** The board writes
   these from `trigText` and `chipsOf` in `app.html`. The tray would need a PowerShell copy of that
   wording: a second home for one capability. Every scene in `scenes.json` has `trigger.type`
   "manual", so a schedule hint such as "Weekdays 8:30" would claim a schedule that is off
   (`ux-statements-are-true`). The hints also add about 30 px (item 19). Pick: no hints; only the
   `hints` state draws them. Alternative: build the hint once on the server and have both read it.

9. **The last change, with Undo.** One row: the newest run's title, time and reason, with Undo. It
   reads `$script:runUndo`, the record the run toast's Undo uses, and calls `Invoke-RunUndo` in the
   process. The answer replaces the row: "Focus undone", "Put back 6 windows." The words are
   `Invoke-RunUndo`'s and `Apply-Scene`'s own, so the toast and the panel always agree (measured).
   States: live, undone, partly undone, ended by a later run that moved nothing, and nothing to
   undo since the tray started (one quiet line, no button). Gain: Undo stays reachable after the
   toast has faded into the notification centre. Loss: none. Pick: yes.

10. **Pause Triggers (new).** A ghost button in the footer opens For 30 Minutes, For 1 Hour, For
    the Rest of Today. While paused, an amber strip at the top says until when, with Resume, and
    the button is gone. Pause stops every scene trigger in `Step-Tray` (schedules, call start and
    end, desk, new window, activity, size, gaps, setup, no external monitor, grid), the gap fill and
    the meeting offer. A scene the owner presses (panel, menu, jump list, board) still applies.
    Missed schedules do not run late; the next trigger after the pause acts as usual. The pause end
    is a `pausedUntil` time in `state.json` that the existing 1 s tick compares against: no new
    timer or process, and it survives a tray restart. Pausing and resuming are the owner's own acts
    and move nothing, so they need no Undo notice (decision `run-undo`, 2026-11-23). Gain: a
    presentation or a screen share without surprises; today the only way is to turn triggers off
    scene by scene. Loss: one more state the owner can forget; the strip and item 11 answer that.
    Alternatives: a fixed one-hour pause with no menu; "Until I Resume". Pick: the menu, 1 Hour as
    the button's default. Departs from: decision `triggers`, which has no pause; every trigger is
    on or off per scene. Owner grant: yes.

11. **Paused icon (option `badge`).** While paused, the tray icon carries a small amber pause mark,
    and its tooltip says "Tile Windows: triggers paused until 3:15 PM". The glyph is already drawn at
    run time, so a second bitmap is cheap (measured: the `Drawing.Bitmap` code in `tray.ps1`). Gain:
    the pause shows without opening the panel. Loss: none seen. Pick: yes.

12. **The next meeting (option `meeting`).** From `agenda.json`, read every 30 s today. It has no
    title, so the row says "Teams meeting at 2:30 PM, in 25 min" and "31 people, so Listen applies
    when the call starts" (the scene `Get-SizeId` picks). States: next meeting; in a call ("When it
    ends, Focus comes back", the scene `Step-CallTrigger` keeps); unknown, when the file is missing
    or not today's ("Today's meetings are unknown", never "none", by `ux-unknown-is-not-empty`); and
    none left. The row is absent while no scene has the size, gaps, offer or call trigger on
    (`ux-control-earns-place`). No button: the scene tile below is the act. Gain: the owner sees what
    the app will do next. Loss: one row of height. Alternatives: the day's meetings as a strip; an
    Apply button in the row. Pick: the next meeting only. A title would need the morning task to
    write one; not drawn.

13. **No Fill Empty Cells switch (option `fill`, drawn so it can be judged).** Fill is one switch
    per scene layout, on one monitor (`fill.mon`). Turning it off writes a held layout that only
    `app.html` computes (one home), through POST /layout (ruling 16:18 CST, decision
    `monitor-setups`). Turning it back on clears that held layout, and the panel could not undo it.
    Its effect (windows waiting in Windows That Stay Put) shows only on the board. Pause (item 10)
    covers "stop moving my windows". Pick: leave it out. Alternative: a read-only line ("Fill is off
    on the Ultrawide") that opens the board.

14. **A different setup.** With the ultrawide unplugged, the chip says the setup's name, the map
    draws the laptop and a dashed outline where the ultrawide was, and a line says "3 windows wait in
    Windows That Stay Put. Their screen is unplugged." (decision `monitor-setups`, item 9 and the
    reason text). The count comes from the last apply's `left[]` with that reason (measured:
    `tile.ps1` header). Pick: yes. Unmeasured: whether the tray keeps `left` from `Apply-Scene` today;
    it reads only `placed`.

15. **Applying.** `Apply-Scene` runs `tile.ps1` on the tray's own thread, so the panel cannot paint
    while it runs (measured: the `& $tile` call in `Apply-Scene`). The panel shows "Applying
    Meetings" before the call, with the tiles off, then the answer in the Undo row. No spinner can
    turn. Alternative: run the apply in a runspace so the panel stays live; a bigger change to the
    tray. Pick: the still state for now.

16. **Settings unreadable.** When `config.json` cannot be read, the panel says "Tile Windows can't
    read its settings." and offers Open Tile Windows, where the board shows the reason
    (`ux-no-dead-end`, `ux-machine-text-hidden`). Undo and Pause stay where they are when the Undo
    record exists, since they do not need the config. Pick: yes.

17. **The pinned taskbar button opens the panel (option `pinpanel`).** Today a click runs
    `tray.ps1 -Open` (the Start shortcut, `install.ps1` line 86), which signals the running tray
    (`openEv`), which runs `Open-App` and opens the board in the browser. New: the Start shortcut
    passes a new flag, `-Panel`, with its own signal; the tray shows the panel just above the
    taskbar, centred on the cursor's x when the signal arrives, clamped to the screen. `-Open` keeps
    its meaning, because `install.ps1` line 110 starts `tray.ps1 -Open` after an install and should
    still open the board. Unmeasured: where the owner's pin lives and what it runs. No
    `Tile Windows` link is in `%APPDATA%\Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar`
    as Bash sees it. If the pin is a copy of the old shortcut, it keeps `-Open` until he pins it
    again. Gain: the pin opens the richer
    thing the owner asked for, and the board is one press further. Loss: one more press to reach
    the board; a click with no tray running still starts the tray first (about one second of
    PowerShell start, unmeasured). Alternative: keep the browser on a click and put the panel on the
    jump list only. Departs from: `install.ps1` line 86, the Start shortcut's `-Open`; `tray.ps1`, a new `-Panel`
    flag and signal beside `-Open` and `openEv`. Owner grant: yes.

18. **A jump list on the pinned button (option `jump`).** Right-click on the pin: a Scenes group
    (each scene, applied with one press) and Tasks (Undo Last Change, Open Tile Windows). Windows
    draws it; the tray writes it with `ICustomDestinationList` and `SetAppID($TileAppId)`, the id the
    Start shortcut carries (unmeasured; it needs a C# `Add-Type`, as `TileShortcut` already does).
    The tray rewrites it when the scene names in `config.json` change, which the tick already
    reads. Each item is a shortcut that starts `tray.ps1 -Link tilewindows://...`, about one second
    of PowerShell start per press (unmeasured). Limits: no check marks, no live text, no disabled
    items. So no Pause entry (it cannot show whether triggers are paused). Undo Last Change is a
    fixed shortcut, so it cannot carry the newest run's id; `Invoke-RunUndo` answers "later" to any
    id but the newest (measured). It needs a new link form, `undo?run=latest`, which undoes the
    newest record and answers with the run-undo toasts when there is nothing to undo. Pick: yes.
    Departs from: `tray.ps1` `$linkOk`, which accepts `undo?run=<id>` and `open` only; it would also
    accept `apply?scene=<id>` and `undo?run=latest`. Owner grant: yes.

19. **Height.** The picked panel is about 580 px tall at 100 % scale (about 680 px with trigger
    hints and the Fill switch). On the laptop alone at 150 % scale (800 px tall in layout units, less the 48 px
    taskbar), it fits; at 175 % it does not. Pick: the panel's height is capped at the working area
    less 24 px, and the scene tiles scroll inside it. Unmeasured: the
    scale the owner's laptop runs at.

20. **The right-click menu stays as it is.** Open Tile Windows, Apply Scene, Quit. Quit is not in
    the panel: a stop belongs behind a deliberate right-click. Gain: no habit breaks. Loss: two ways
    to apply a scene. Alternative: add Pause and Undo to the menu. Pick: keep.

21. **The board in its own window (option `appwin`, not picked).** Open the board with
    `msedge --app=<url>`, a window with no browser bar. Gain: the board feels like an app. Loss:
    Windows groups that window under Edge, not under the pin, so the taskbar shows a second button
    (unmeasured), and its scope is the board, not this panel. Pick: not in this lane; worth its own
    lane if the owner wants it.

22. **Not feasible from the tray.** Thumbnail toolbar buttons, an overlay badge on the pinned
    button and taskbar progress all need a window in the pin's taskbar group. The tray has no such
    window, and the panel is a flyout that does not show on the taskbar. Not drawn.

23. **Keyboard and screen reader.** Win+B moves focus to the tray; Enter on the icon should open the
    panel (unmeasured: whether WinForms maps the key select to `MouseClick` or only `Click`). In the
    panel: Tab moves through the Undo row, the tiles, Pause and Open; arrow keys move between tiles;
    Esc closes and returns focus to the tray. Each tile's name is its scene, with "On screen" and
    "Set for this setup" as part of its label. WPF exposes these to Narrator through UI Automation
    (unmeasured).

## Owner grants needed

Items 2 (the double-click goes), 10 (Pause Triggers, a new state across every trigger), 17 (the
pinned click opens the panel, through a new `-Panel` flag on the Start shortcut) and 18 (the jump
list, with two new link forms: `apply?scene=<id>` and `undo?run=latest`).
