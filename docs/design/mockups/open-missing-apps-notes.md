# Open missing apps: design notes

Mockup: `open-missing-apps.html`, beside this file. Owner's ask, 2026-12-03 12:14 CST: "can this
kinda instead be somehow configuring what kinda apps / setup i want upon restart depending on how
many screens ih ave? ie auto open teams and put on this screen, open outlook on this area, claude
here, chrome here, etc?" Designer kind: informed.

Deep links: `#s=<state>`, plus `w=1024`, `t=light|dark`, `labels=0` and `hide=<option,...>`. With
no `t`, the page follows the system theme. `#s=all` shows every state.
States: `op-today`, `op-pin`, `op-list`, `pg-pick`, `rn-run`, `rn-done`, `si-trig`, `si-setup`,
`nt-toasts`. Option keys for `hide`: `list` (item 1), `withsetup` (item 13), `keep` (item 17).

Sizes: 1440 and 1024 (app.html changes its frame at 1180), light and dark. `layout.py devices`
gives no device list for this repo, so these are the brief's sizes, as in `monitor-setups-notes`.
Tokens and app CSS are app.html's (checked against main c28f6f0); the notification chrome is
`run-undo.html`'s.

Focus ids for the waiting page, each prefixed by its state key: `-ghost`, `-open`, `-prog` and
`-openbtn` (op-pin), `-list` (op-list), `-dlg` (pg-pick), `-stop` (rn-run), `-fail` (rn-done),
`-trig` (si-trig, si-setup), and in nt-toasts `-progress`, `-done`, `-partial`, `-stopped`,
`-undone`, `-undone-part`, `-keep`.

**The answer to "depending on how many screens".** Pins already live per setup (decision
`monitor-setups`, item 5). So Open When Closed, which sits on a pin, is per setup too: Desk can
open Teams on the portrait and Chrome and Claude on the ultrawide, and Laptop Only can open a
different set. The sign-in trigger (item 13) picks the scene for the setup that is plugged in.

Terms. A **ghost** is a pinned app that is not open, drawn in its cell. **Open When Closed** is the
pin's switch. A **run** is one apply, as in decision `run-undo`.

Unchanged from main: the board, pins, fill, Windows That Stay Put, the setup strip, every existing
trigger and the run toast's look.

## 1. Where the owner turns it on

1. **The switch lives on the pin** (`op-pin`). Options: a switch in the Window section of a
   selected pin, Open When Closed (pick); a checklist in the Scene section, one row per pin
   (`op-list`, option `list`); no setting at all, only the Open Apps button under the board.
   Gain: the switch sits beside the cell it fills (house rule ux-control-beside-area), and it
   follows the pin per setup. Loss: to see every app a scene opens, the owner looks at the board's
   arrow marks, not one list. The list option shows them all, away from the cells.
   Departs from: nothing; new. Owner grant: yes.
2. **A closed pin draws as a ghost in its cell** (`op-pin`, against `op-today`). Today the cell is
   empty and only the line under the board names it ("Not open: ...", app.html `overText`, from
   the engine's `P.missing`, the one source for closed pins). The ghost is a dashed outline in the
   app's colour; with Open When Closed on, it shows an arrow mark and "Opens with the scene", else
   "Closed" (the word "Not open" stays only in the line under the board). A ghost
   is selectable, so it has an inspector. Gain: the owner can see and set what will open where.
   Loss: a busy board shows more outlines. Pick: ghost.
   Departs from: app.html's board, which draws placed windows only.
3. **Open Apps under the board** (`op-pin`, `-openbtn`). The "Not open" line gains a button,
   "Open N Apps", counting the closed pins with Open When Closed on. It runs the same open and
   place as Apply, for those pins only. Gain: a way to open apps without moving anything else.
   Loss: one more button. Pick: add it. Departs from: nothing; new.
4. **Pins only, not fill apps.** Default fills Chrome and Claude; it does not pin them. A fill app
   has no cell and no count, so Tile Windows cannot know where or how many to open. Options: pins
   only (pick); also open each fill app once. The owner pins Chrome to open it. Gain: every open
   has a cell. Loss: one drag per fill app first. Departs from: nothing; new.
5. **One start per app per run.** An app with a window open anywhere is moved, never started again.
   Two pins of one app (two Claude cells) get one start; the second pin fills only if a second
   window shows. Unmeasured: which apps make a new window on a second start. Pick: one start.
   Departs from: nothing; new.

## 2. How Tile Windows finds the program

6. **Start menu entry, learned from the app's own window** (`op-pin`, `-prog`). The program is per
   app, so it lives beside `appNames` in scenes.json, as `launch`, keyed by process name:
   `{"ms-teams": {"name": "Microsoft Teams", "id": "MSTeams_8wekyb3d8bbwe!MSTeams", "from": "start"}}`.
   The tray starts it as `explorer.exe shell:AppsFolder\<id>`, which works for packaged apps and
   desktop apps alike. The order to find it, first match wins:
   1. the program behind the app's window, read the first time the board sees that window open
      (a packaged app's AppUserModelID, or a desktop app's exe matched to a Start shortcut);
   2. the Start menu entry whose name matches the app's name in `appNames`, when exactly one does;
   3. the owner picks in Choose a Program (item 7);
   4. Browse for a Program File, stored as a path (`"from": "path"`).
   Read on this PC, 2026-12-03 (`Get-StartApps`): Teams `MSTeams_8wekyb3d8bbwe!MSTeams`, Outlook
   `Microsoft.OutlookForWindows_8wekyb3d8bbwe!Microsoft.OutlookforWindows`, Claude
   `Claude_pzs8sxrjxfjjc!Claude`, Chrome `Chrome`. The same read returned "Microsoft Teams classic
   (work or school)" and "Outlook (classic)", so a name alone picks wrong; step 1 comes first. The id
   shows only in a closed "What Windows calls it" disclosure.
   Options: as above (pick); a path only (breaks on each Store update, since packaged paths carry
   the version); the owner always picks. Gain: no setup for the common apps. Loss: a window must be
   seen once, or the name must be unique.
   Departs from: nothing; `tile.ps1` and `tray.ps1` start no program today (no `Start-Process` in
   `tile.ps1`). New key in scenes.json.
7. **Choose a Program** (`pg-pick`). Opens from Change on the program row, or on a switch-on that
   finds no single match. The best match is first, with its reason in one line; then the other
   Start menu entries, a search box, and Browse for a Program File last. Gain: the owner fixes a
   wrong or missing program in one place. Loss: a dialog. Pick: dialog. Departs from: nothing; new.

## 3. Order, waiting, slow and failed starts

8. **Order** (`rn-run`). Options: start each program two seconds apart in pin order, and place each
   window as it shows (pick); start all at once; start one, wait for its window, then the next.
   A window has arrived when it holds 3 s and is at least 400×300: the New Window trigger's test
   (`Step-NewWindow`, tray.ps1; decision `triggers`), so a sign-in prompt or splash is not placed.
   A last pass places everything when the run ends. Gain: a slow app never holds up a fast one, and
   the disk is not hit by five starts at once. Loss: placing in steps moves fill windows more than
   once. Departs from: nothing; new.
9. **Running is not the same as having a window.** An app whose process runs with no window yet
   (Teams and new Outlook start themselves at sign-in; Windows may restore apps) counts as starting.
   It is waited for, never started a second time. Gain: no second Teams. Loss: an app stuck in the
   tray with no window waits its full time. Pick: wait. Departs from: nothing; new.
10. **Slow start** (`rn-done`, Claude). Each app gets 60 s. Past that, the run ends and says the app
    is still starting; its ghost turns amber and its cell waits. If its window shows in the next
    5 minutes, the tray places it and adds that move to the run's Undo record. Options: keep waiting
    5 minutes (pick); give up at 60 s and let the owner apply again. Gain: a slow sign-in still ends
    in place. Loss: a window can move up to 5 minutes later. Departs from: nothing; new.
11. **Failed start** (`rn-done`, Spotify). The start throws (no such program), or the process exits
    with no window. The ghost turns red, "Did not open". The Window section says why in plain words
    and offers Choose a Program and Try Again. The run toast names it. It is never retried on its
    own. Departs from: nothing; new.
12. **Stop** (`rn-run`, `-stop`; `nt-toasts`, `-progress`). A run can take a minute, so it needs Stop
    (house rule ux-long-run-stops). On the board, Apply becomes Stop Opening while the run lasts; the
    toast has Stop. Stop starts no more programs and places what has shown. What started stays open,
    and Undo can close it. Gain: the owner can end a run that started wrong. Loss: the toast's Stop
    needs a new link route (Input Needed). Departs from: decision `run-undo`, whose link knows only
    `undo` and `open`.

## 4. Run at sign-in

13. **Open and Place at Sign-In** (`si-trig`). Options: a new extra trigger in a new Sign-In group,
    with On (a setup, or Any Setup) and Wait N s (pick); an Also at Sign-In box on Use This Scene on
    This Setup (`si-setup`, option `withsetup`). It fires once per sign-in: on the tray's first tick
    after the Startup shortcut starts it, only while Windows' sign-in time is under 10 minutes old,
    so a tray restart in the day does not fire it. It waits N s first (default 30, at most 300) so
    apps that start themselves get a head start. Then it opens the scene's apps with Open When
    Closed on and places every window. Which scene: the one set to the plugged setup; else one set
    to Any Setup; a tie goes to the first in the rail. Gain: Desk and Laptop Only each get their own
    morning. Loss: one more trigger. The option has fewer controls, but sign-in then needs the setup
    trigger on, which also moves windows on every plug-in.
    Departs from: `tray.ps1` `Step-Tray` (line 248), which skips the setup scene on its first tick
    (`if ($s.lastKey -and ...)`), so today nothing applies at sign-in; and `install.ps1` (lines
    89-90), whose Startup shortcut already starts the tray at sign-in. Owner grant: yes.
14. **Sign-in and Return to the Desk.** Decision `triggers` says the first unlock of the day applies
    Default (`$s.deskDay`, tray.ps1 lines 290-296). Right after a sign-in run, that would undo it.
    Pick: a sign-in run counts as the day's first desk apply (it sets `deskDay`). Option: leave both,
    so Default runs on the first unlock after a sign-in run. Gain: the sign-in layout stays.
    Loss: Default's first-unlock run is skipped on days with a sign-in run.
    Departs from: decision `triggers`, Return to the desk. Owner grant: yes.
15. **Which runs open apps.** Options: Apply by hand (board and tray menu), Open Apps, and the
    sign-in trigger only (pick); every run; also Use This Scene on This Setup. The likely harm is a
    re-flow (New Window, Work Match, Return to the Desk, a call, the grid switch) starting an app the
    owner just closed. The switch's hint says this once. Gain: closing an app keeps it closed.
    Loss: plugging in the ultrawide mid-day places windows but opens nothing; Apply does.
    Departs from: decision `triggers`, where every trigger only places windows. Owner grant: yes.

## 5. The notification and Undo

16. **One toast that changes in place** (`nt-toasts`). While apps start: "Morning: opening 5 apps",
    a Windows progress bar ("2 of 5 placed", "Starting Claude") and Stop. When the run ends, the same
    toast becomes the run toast of decision `run-undo`, with Undo, and says which apps it opened and
    which did not. A slow or failed app adds Open Tile Windows, which opens the board with that pin
    selected. Options: one toast (pick); a progress toast, then a separate result toast. Gain: one
    entry in the notification centre per run. Loss: the toast's tag and group must stay fixed across
    the update. Departs from: decision `run-undo`, whose toast has no progress and no Stop.
17. **What Undo means for an opened app.** Options: Undo puts the moved windows back and closes each
    window the run opened (pick); Undo moves only and leaves opened apps open; two buttons, Undo and
    Undo, Keep Apps Open (option `keep`). The close is the one the X button sends, never a forced
    quit, so an app that asks to save keeps its prompt. A window the owner moved or brought to the
    front since the run is left open, as `Invoke-RunUndo` (tray.ps1) leaves a window the owner
    moved. An app that stays in the tray when its window closes keeps running there, so the toast
    says "Closed the windows of ...", not "quit". An app the run did not start (Teams, which started
    itself) is never closed. The header Undo on the board, after an Apply by hand, does the same
    through the same tray call. Gain: Undo reverses the whole act, as the 2026-11-23 ruling asks.
    Loss: a close can lose a draft in an app that does not ask; the "used since" rule limits that.
    Departs from: decision `run-undo` ("Undo restores the moved windows' places and the scene"), and
    `Invoke-RunUndo`, which closes nothing. Owner grant: yes.

## 6. Data

18. **Shapes.** A pin gains `"open": true`. The config gains `launch` beside `appNames` (item 6). A
    scene gains `auto.signin` with `opts.signin.setupKey` (a setup key, or empty for Any Setup) and
    `opts.signin.waitSec`. The run record gains `opened: [{app, hwnd, pid}]` for Undo. Since pins are
    per setup, `open` is too. Departs from: scenes.json v4; needs a config upgrade, which run-undo's
    audit row 7 lists as a debt (`config-upgrade-no-undo`).

## Critique

`impeccable critique` on this mockup before hand-off: single context (no sub-agent tool), detector
clean (0 findings), no browser overlay (the pane renders file:// as a static copy). Fixed: the ghost
said "Opens when closed" on a closed app (now "Opens with the scene"); "Not open" showed on the ghost
and the line under the board (the ghost now says "Closed"); the switch hint ran four lines (now one).

## Open questions for the owner

- Item 1: the switch on the pin, or the scene's list? (`op-pin` against `op-list`.)
- Item 13: a new sign-in trigger, or a box on the setup trigger? (`si-trig` against `si-setup`.)
- Item 14: does a sign-in run stop Default's first-unlock run that day?
- Item 15: which runs may open apps?
- Item 17: does Undo close the apps the run opened, and is a second button wanted?
