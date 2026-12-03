# Edge drops the board page on Esc in full runs

Decision: none on record. Found in full runs on 2026-11-23 (3 runs), 2026-11-30 17:20 CST (714 s in, Edge 157.0.4341.60) and 2026-12-03 12:32 CST (350 s in, Edge 158.0.4370.45, shard 3). Recorded 2026-12-03 12:34 CST. Line numbers are at main, c28f6f0.

In the draw-zone cases, the Esc key sent by `Input.dispatchKeyEvent` (test/setup-page.ps1:1141) makes the headless Edge lose the board page. Edge stays alive. The board's page target goes away, and a new page target at about:blank appears. Every time it happened, it happened during that key event. `Note-EdgeDrop` (test/setup-page.ps1:492) writes the drop to drop.txt: "drop target ... type page, url 'about:blank'", with the page's last known URL the board. The harness then relaunches Edge (`Revive-Edge`, test/setup-page.ps1:540), and the checks around the relaunch fail.

No crash report is in Crashpad/reports. app.html has no window.close or navigation call.

Harm: a red full run on a change that cannot cause it. It blocks merges, and it teaches readers to scroll past real failures.

Likelihood: unmeasured. Seen in 5 runs across 3 dates.

Recovery: none in the code. The relaunch does not bring the failing checks back.

Fix: try two routes. (a) On the drop, reattach to the about:blank page and reload the board instead of failing. (b) Send Esc another way, with a different key code or a JS-dispatched event, and see whether the drop stops. Write a red case first for whichever route is taken.
