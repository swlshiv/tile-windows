# A Focus schedule that is not saved shows as on, then a reload drops it

Decision: scene triggers (`triggers`). It covers schedule triggers. It does not say how Save works.
Related: note `inert-grid-switch-looks-live`, where a switch reads as on and does nothing.
Walk: run ux-walk-224599, design reviewer, headless, fixture windows, 2026-11-30 15:16 CST.
Recorded 2026-11-30 15:18 CST.

What happens. Board edits autosave. Triggers need Save. On the Focus scene the owner picks On a Schedule and does not press Save. The rail then says "1 of 7 scenes have triggers on", and the card shows the schedule. After a reload the schedule is gone. No warning shows.

Steps.
1. Open the Focus scene.
2. Pick On a Schedule. Do not press Save.
3. Check the rail and the card. The rail says "1 of 7 scenes have triggers on". The card shows the schedule.
4. Reload the page.
5. The schedule is gone. No warning shows.

Harm. The rail and the card say the scene runs on a schedule. After the reload it does not.

Shot. 20a-focus-schedule.png

Likelihood. Unmeasured. Any trigger that is set and not saved reaches this.

Recovery. Set the schedule again, then press Save.

Fix. Not chosen.
