# Picks Claude took for the owner

Asked 2026-11-30 11:56 and 11:59 CST. Explore sweep 2026-11-30 12:18 CST, with the coordinator's corrections applied.

**What this is.** Every reversible pick an agent made about behaviour and UI, without an owner answer. The owner reviews them here. An approved or overridden pick moves to its own record and leaves this list. Owner rulings are not listed here.

**How to answer.** Give the row number, then "approve", or "override" with the alternative shown in that row.

Owner answers may also sit on the Tile Windows Choices page, which is not in this repo. So "Not approved" can be wrong.

**Names used.**
- Decisions: `triggers` (scene triggers), `stack-and-lock` (stack and lock), `monitor-setups` (monitor setups), `run-undo` (Undo from an automated act's notification), `bay-list` (bay list), `layout-free` (Layout free), `live-move-guard` (live-move guard), `fill-controls` (Fill Empty Cells).
- Design notes: each `-notes` id is a design-notes file. "Items N" are its numbered items.
- Notes and plans: `gap-fill-builder-choices` and `split-cell-fast-k1` (notes), `meeting-hold-clears-on-one-read` (note on a known edge of the call hold), `layout-free-build` (plan).
- Debts, meaning known gaps: `teams-call-detection-misses` (Teams calls that detection misses), `config-bad-file-no-undo` (a bad config file has no Undo).
- Deferred items: `open-missing-apps` (apps opened and placed per setup on restart).

Areas run newest first, by each area's latest pick. Rows run 1 to 73 across the file.

## Look at these first

1. Row 4: Undo audit rows 8-13 get no Undo. Those are an offer before a meeting, agenda reads, the morning agenda file, the owner's own Forget, the first run, and install.ps1. This conflicts with the owner's 13:07 CST ruling of 2026-11-23 in `run-undo`.
2. Row 5: a config file that does not parse gets no Undo. This conflicts with the same 13:07 CST ruling.
3. Row 6: autosave gets no Undo. This conflicts with the same 13:07 CST ruling.
4. Row 59: fast split K1. The code calls it "the owner's pick", but no record holds an owner ruling.
5. Row 13: the PR 123 plug-in button. The coordinator pick is "Remove This Setup". The PR 123 branch still draws "Don't Add This Setup".

## Held windows and Fill Empty Cells

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 73 | 2026-12-03 12:17 | PR 127 takes b: a held entry with no title match does not fall back to another window of its app, and goes to Windows That Stay Put. | a, fall back to any unclaimed window of that app. | PR 127 (held-window fallback), tile.ps1 `$HELD_APP_FALLBACK`; decision `fill-controls` (Fill Empty Cells, owner, 2026-11-12 12:05 CST) | Not approved. The owner's 12:14 CST reply, 2026-12-03, asked for apps opened and placed per setup instead; deferred `open-missing-apps`. |

## Undo notices

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 1 | 2026-11-12 15:11 | Runs that move nothing keep the tray balloon; one toast shows at a time; the toast has no Open button and carries Undo in the same toast; a window moved since the run stays put; a tray restart drops Undo; Do Not Disturb is left to Windows; tray-menu runs also get the toast. | Balloon for all runs; an Open button; a restart keeps Undo. | Design notes `run-undo-notes`, items 2-14 | Partly approved: the owner ruled a toast with Undo on 2026-11-12 15:06 CST; choices 5, 12 and 13 not granted. |
| 2 | 2026-11-12 15:16 | Undo restores the moved windows' places and the scene the run changed; Undo is offered until the next run or a tray restart, with no timer; Undo counts as the owner's own move; a tray-menu Apply Scene gets the same toast and Undo; there is no Apply Again; a stale Undo says so. | Not named. | Decision `run-undo` | Not approved. |
| 3 | 2026-11-12 16:07 | App names come from `scenes.json`; the run notice is a toast when the Start shortcut exists, else the tray balloon. | Not named. | Decision `run-undo` | Not approved. |
| 4 | 2026-11-23 13:13 | An offer before a meeting, the agenda reads, the morning agenda file, the owner's own Forget, the first run, and install.ps1 get no Undo. | Undo for each. | Decision `run-undo`, audit rows 8-13 | Not approved. Conflicts with the 13:07 CST ruling. |
| 5 | 2026-11-23 13:15 | A config file that does not parse gets no Undo; Show Old File is offered instead. | Copy the bad file back. | Debt `config-bad-file-no-undo`; PR 123 (plug-in notices) | Not approved. Conflicts with the 13:07 CST ruling. |
| 6 | 2026-11-23 13:19 | Autosave gets no Undo, since the header Undo covers the user's own edits. | Undo for each autosave. | Decision `run-undo`; PR 117 (autosave) | Not approved. Conflicts with the 13:07 CST ruling. |
| 7 | 2026-11-23 15:11 | A retired setup switch gets no Undo, since Undo would restore a dead field. | Restore the switch. | PR 121 (retired setup switch); decision `run-undo` | Not approved. |
| 8 | 2026-11-23, time not recorded | A toast shows when a read adds a setup; none shows for the first setup; it pops up like a run toast. | Centre only. | PR 123, notes `setup-added-notice-notes`, items 1-3 | Not approved. |
| 9 | 2026-11-23, time not recorded | If the setup changed since, the press does nothing and says so. | Undo anyway. | PR 123, notes `setup-added-notice-notes`, item 6 | Not approved. |
| 10 | 2026-11-23, time not recorded | "Show Old File" selects the bad file in Explorer; the toast body is plain text with no file name. | File names in the body. | PR 123, notes `config-bad-file-notice-notes`, items 2-4 and 7-8 | Not approved. |
| 11 | 2026-11-23, time not recorded | A config upgrade that adds only fields, which switch off, gets no toast. | A toast for every upgrade. | PR 123, notes `config-upgrade-notice-notes`, item 1 | Not approved. |
| 12 | 2026-11-23, time not recorded | The upgrade toast reads "Starter scenes added"; its Undo removes only scenes left unchanged; it has no timer. | Remove all; a timer. | PR 123, notes `config-upgrade-notice-notes`, items 2, 4-6 and 8 | Not approved. |
| 13 | 2026-11-24 09:39 | The plug-in button reads "Remove This Setup" and removes the setup and remembers the no. | "Don't Add This Setup". | PR 123 (plug-in notices); its branch still draws the old wording and must change | Not approved. |

## Teams trigger

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 14 | 2026-10-22 12:57 | The activity map sends Claude to Focus, Procore and NetSuite in Chrome to Focus, and PowerPoint and Excel to Review; returning to the desk after 5+ min locked or 10+ min idle applies Default; new starter scenes are Listen, Solo and Thursday Prep. | None named. | PR 7 (activity map) body; decision `triggers` | Partly approved: the owner ruled the trigger kinds only; time not recorded. |
| 15 | 2026-11-23 12:59 | A Teams tab in Edge or Chrome counts as a call when the browser holds the microphone; Meet does not. | Not named. | PR 116 (browser calls); debt `teams-call-detection-misses` | Not approved. |
| 16 | 2026-11-23 14:10 | An open Teams meeting window counts as a call only while today's agenda shows a Teams event that is not free; with no agenda for today, the old rule applies. | (a) Always count it. (b) The old rule. | PR 119 (calendar gate, logged 15:26); debt `teams-call-detection-misses` | Not approved. Coordinator pick; owner may override. |
| 17 | 2026-11-23 14:48 | Once a call starts from a meeting window, it stays on while that window stays open, even past the event's end; a known edge is that the hold clears on one read (note `meeting-hold-clears-on-one-read`). | Drop the call at the event end. | PR 119 (calendar gate) | Not approved. Coordinator pick. |

## Monitor setups

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 18 | 2026-11-17 09:50 | Monitors are keyed by hardware ID; a setup is the sorted set of monitor IDs; each setup has its own layout. | The device name and size as the key; shared layouts. | Decision `monitor-setups` | Not approved. |
| 19 | 2026-11-17 11:47 | Save keeps only the name and triggers; layouts autosave; built-in scenes save per setup; Stay Put is per setup; there is no autosave toast. | Save with layouts. | Decision `monitor-setups` | Not approved. The owner ruled autosave itself. |
| 20 | 2026-11-17 11:47 | The closest setup is the known one sharing the most monitors; the setup strip sits above the board; a setup change shows no toast; the Monitors and Setups dialog names setups like "Laptop + Portrait"; a follow marker icon shows; an unplugged screen reads "Its screen is unplugged". | A rail section; a toast. | Decision `monitor-setups` | Not approved. |
| 21 | 2026-11-17 13:26 | The laptop screen is the built-in monitor, and the wide role goes to the widest external monitor; this departs from main. | Wait for all three monitors. | Decision `monitor-setups` | Not approved. |
| 22 | 2026-11-17 13:28 | The grid trigger "ultrawide" means whichever monitor holds the wide role. | The old default. | Decision `monitor-setups` | Not approved. |
| 23 | 2026-11-17 15:30 | A monitor's windows go to Stay Put as "Its screen is unplugged"; a window pinned to a role that no monitor holds goes there too. | A "Missing" list. | Decision `monitor-setups`, owner item 9 | Partly approved: the owner ruled item 9; the extension is not approved; time not recorded. |
| 24 | 2026-11-17 16:18 | A config write through POST /config never writes layouts. | The config includes layouts. | Decision `monitor-setups` | Not approved. |
| 25 | 2026-11-17 18:05 | A refused save after a setup change shows an amber strip with Refresh; Apply or Refresh onto a new setup clears Undo; a monitor with no grid gets an "Add a Grid" button. | "Try Again". | Decision `monitor-setups` | Not approved. |
| 26 | 2026-11-17 18:07 | A lone monitor with several roles gets its grid seeded in role order: wide, tall, laptop. | Not named. | Decision `monitor-setups` | Not approved. |
| 27 | 2026-11-17 19:03 | A -Monitor wide with no wide role falls back to the widest screen, as main did. | Refuse. | Decision `monitor-setups` | Not approved. |
| 28 | 2026-11-17 20:26 | "Follow Desk Again" removes a scene's own layout for this setup and stays on the card menu. | Mockup placement. | Decision `monitor-setups` | Not approved. |
| 29 | 2026-11-17 20:33 | Any setup or monitor can be renamed, plugged in or not. | Not named. | Decision `monitor-setups` | Not approved. |
| 30 | 2026-11-17 20:56 | Forget refuses only the setup in use; forgetting a monitor removes its setups; forgetting a setup switches off the triggers aimed at it. | Refuse more. | Decision `monitor-setups` | Not approved. |
| 31 | 2026-11-17 23:14 | The no-ID state is dropped; size is used only when Windows reports no device. | The mockup's no-ID state. | Decision `monitor-setups` | Not approved. |
| 32 | 2026-11-18 11:08 | Every card kind is an icon (Built-in, Custom, Not saved), and Edited is a separate amber dot. | Words. | Decision `monitor-setups`, owner ruling | Partly approved: the owner ruled icons on 2026-11-18 11:08 CST; the all-three variant is not approved. |
| 33 | 2026-11-20 17:37 | A save keeps a closed window's entry, which reverses main. | Main's rule. | PR 108 (save and closed windows) | Not approved. |
| 34 | 2026-11-23, time not recorded | A declined setup shows the strip line "Not added. A board change here adds it."; a board edit re-adds it. | A silent re-add; refuse edits. | PR 123, notes `setup-added-notice-notes`, item 7 | Not approved. |
| 35 | 2026-11-23, time not recorded | A control in Monitors and Setups clears a remembered no; the toast offers "Add It Back". | No button after. | PR 123, notes `setup-added-notice-notes`, items 5 and 8 | Not approved. |

## Board wording and hints

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 36 | 2026-10-22 09:19 | The theme is a labelled choice: Match Windows, Light or Dark. | None named. | PR 2 (theme settings) body | Not approved. |
| 37 | 2026-11-12 13:45 | A reason counts as shared when more than half the shown windows share it; this is on by default; a capped list counts only visible windows. | A reason under each chip. | Decision `bay-list` | Not approved. Pending owner confirm. |
| 38 | 2026-11-20 11:04 | An inert chip shows a dashed tag with its reason, such as "Not a call scene", "No setup picked" or "No app maps here". | Mark only; struck through. | Design notes `inert-trigger-switch-notes`, items 1-4 | Not approved. |
| 39 | 2026-11-20 11:04 | The inert switch shows an "On, inactive" amber track; the rail counts working triggers only; a callout shows for a scene with inert triggers only. | A dimmed row. | Design notes `inert-trigger-switch-notes`, items 5, 7, 9 and 11 | Not approved. |
| 40 | 2026-11-20 17:05 | The waiting chip gives kept-half words instead of "No free cell". | Mockup wording. | PR 100 (kept-half wording) | Not approved. |
| 41 | 2026-11-20 17:09 | Every label says "Stay Put", and a pin keeps its name. | "Keep Where It Is". | Design notes `one-act-four-names-notes` | Not approved. |
| 42 | 2026-11-20 17:11 | A preview failure shows a message under the board, with no banner and no Try Again. | A banner; Try Again. | Design notes `selected-fail-status-only-notes` | Not approved. |
| 43 | 2026-11-20 17:21 | The armed Draw Zone button stays pressed; hints name the zones; "Pick Cells by Menu" is offered; a blue dashed cue shows. | A dialog at once. | Design notes `draw-zone-hard-to-find-notes`, items 1-5 | Not approved. |
| 44 | Undated | A forced-colour icon-only chip has padding of 0. | Keep the padding. | The old notes list | Not approved. |

## Process-only

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 45 | 2026-11-17 17:55 | tile.ps1 refuses to move windows when CLAUDECODE is set. | A suite-only guard. | Decision `live-move-guard` | Not approved. |
| 46 | 2026-11-17 18:22 | A tray or server started from an agent shell stays guarded. | Unguarded. | Decision `live-move-guard` | Not approved. |
| 47 | 2026-11-17 18:44 | The skill sets TILE_TEST_ALLOW_LIVE=1 for one command, when the owner asks. | Not named. | Decision `live-move-guard` | Not approved. |
| 48 | 2026-11-20 15:28 | The tray that install.ps1 starts is unguarded; this departs from the 2026-11-17 18:22 guard pick. | Guarded. | PR 95 (install tray) | Not approved. |

## Layout Free and split cells

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 49 | 2026-11-13 09:41 | A window keeps its half by a pin; Join puts the halves back; no share bar shows while S is open; back-to-grid defaults to Snap to Cells. | Unpinned; other defaults. | Design notes `layout-free-notes`, items 5, 9, 10 and 27 | Not approved. |
| 50 | 2026-11-13 09:41 | Items 7, 8, 11, 13-15, 18, 21, 22, 24, 25 and 29 are built as drawn. | As drawn. | Design notes `layout-free-notes` | Not approved. |
| 51 | 2026-11-18 11:14 | Shift+drag moves the whole column line; a plain drag moves the row only. | Other keys. | Decision `layout-free` | Not approved for Shift. |
| 52 | 2026-11-18 11:15 | Open questions S, G, K and M take these build defaults: S, halves only; G, live gap fill on Free Layout monitors only; K, see fast split K1 (row 59); M, none. | A full menu; grid scenes. | Plan `layout-free-build`; decision `layout-free` | Not approved. |
| 53 | 2026-11-18 11:38 | The split menu is a fixed Menu List, not a popover. | A popover. | Design notes `split-cell-notes` | Not approved. |
| 54 | 2026-11-18 11:38 | A double-click always splits side by side. | Other directions. | Design notes `split-cell-notes` | Not approved. |
| 55 | 2026-11-18 11:38 | Halves under 40 px show a first-letter tag, a lock and a stay icon, not the full label. | The full label. | Design notes `split-cell-notes` | Not approved. |
| 56 | 2026-11-18 11:38 | Grid caps for splits (proposed): columns 8 to 24; rows 4 to 8. | The current caps. | Design notes `split-cell-notes`; plan `layout-free-build` | Not approved. |
| 57 | 2026-11-18 16:42 | Free Layout choices F1-F3, F8-F9, F11 and F13-F16, which the owner has not ruled, are built as drawn. | Per choice. | Design notes `free-layout-notes` | Not approved. |
| 58 | 2026-11-19 11:32 | The gap-fill builder throws without -Scene; it moves windows only from a -Last rect that holds the area centre; a merge drops a doubled monitor; an empty area counts as locked. | Not named. | Note `gap-fill-builder-choices` | Not approved. |
| 59 | 2026-11-19 13:12 | Shift+S and double-click split side by side and keep the left half (fast split K1). | Split along the longer side; no trigger. | Note `split-cell-fast-k1` | Not approved. The code calls it "the owner's pick", but no record holds an owner ruling. |
| 60 | 2026-11-20 03:00 | A zone under a split takes one window per whole block, then its open halves. | One per fine cell. | Plan `layout-free-build` | Not approved. |
| 61 | 2026-11-20 05:33 | Other windows of a pinned app keep the "Not in this scene" label. | The engine reason; fill them. | Plan `layout-free-build` | Not approved. |
| 62 | 2026-11-20 06:10 | An open half shows "Zone fills last". | Not named. | PR 74 (zone label) | Not approved. |

## Stack and lock

| # | Date (CST) | Pick | Alternative | Where | Status |
|---|---|---|---|---|---|
| 63 | 2026-11-11 11:10 | Stack and lock designer picks 1-16: a split bottom band; labels by cell width; a padlock on every tile; a stack badge bottom-left; a stack edge on; a lock switch in the inspector; keys L and B; a board hint. | Options in the design notes. | Design notes `stack-and-lock-notes`, items 1-16 | Partly approved: open picks approved 2026-11-11 11:16 CST; some changed by the owner 2026-11-16 about 09:05 CST. Keys L and B: not approved (no ruling). |
| 64 | 2026-11-11 12:28 | If the front window is not open on Apply, the first open back window becomes front. | Not named. | Decision `stack-and-lock` | Not approved. |
| 65 | 2026-11-11 13:05 | A locked tile keeps its cell when the grid changes, so its window may move on Apply. | Not named. | Decision `stack-and-lock` | Not approved. |
| 66 | 2026-11-16 10:53 | A window behind takes the pin unlocked; a resize that covers a closed window's pin removes it with a Drop Note; a merge sends windows to the list; a merge is blocked on locked picks. | Keep closed pins. | Decision `stack-and-lock` | Not approved. |
| 67 | 2026-11-16 12:45 | The Put Behind label never overlaps the circle: the longest text that fits, else an icon, else hidden. | The label must say Behind. | Decision `stack-and-lock` | Not approved. |
| 68 | 2026-11-16, time not recorded | The swap circle is 50% of the block's short side (28-64 px); inside swaps, the rest puts behind. | 60%, or a 64% band. | Decision `stack-and-lock`; design notes `stack-tweaks-notes`, item 2 | Partly approved: the circle is ruled (owner grant in the design notes, 2026-11-16 about 09:05 CST); its size is not approved (owner to confirm). |
| 69 | 2026-11-16, time not recorded | A locked tile stays locked in its new cell after Move It. | Move unlocks it. | Decision `stack-and-lock`; design notes `stack-tweaks-notes`, item 14 | Possibly approved: the design notes record an owner grant (2026-11-16 about 09:05 CST); the sweep found no owner answer. Owner to confirm. |
| 70 | 2026-11-16, time not recorded | Touch shows the padlock on the selection only; the app tag runs full width; the locked-move warning appears at the drop. | Warn at drag start. | Design notes `stack-tweaks-notes`, items 11-13 | Not approved. |
| 71 | 2026-11-16, time not recorded | The merge bar sits under the picks; the first window keeps the span; non-rectangle picks use Fill to Rectangle. | Merge in the inspector. | Design notes `stack-tweaks-notes`, items 24-26 | Partly approved: owner ruling 2026-11-16 about 09:05 CST. |
| 72 | 2026-11-16, time not recorded | Other stack-tweak drawings, items 3-9 and 15-31, are built as drawn. | Per item. | Design notes `stack-tweaks-notes` | Partly approved: owner rulings 2026-11-16 about 09:05 CST. |
