# Fewer columns with Fill off moves a pinned window to Stay Put

Decision: fill controls (`fill-controls`). It says pins the owner set stay as they are.
Walk: run ux-walk-224599, design reviewer, headless, fixture windows, 2026-11-30 15:16 CST.
Recorded 2026-11-30 15:18 CST.

What happens. With Fill Empty Cells off, a change to fewer columns moves a pinned window to Windows That Stay Put. Its reason shows as "Fill is off". The window was Notepad, pinned on cell 6. The status line says only "Ultrawide grid: 4x2". It does not name the window that moved.

Steps.
1. Turn Fill Empty Cells off. Notepad is pinned on cell 6.
2. Change the board to fewer columns. The status line says "Ultrawide grid: 4x2".
3. Notepad moves to Windows That Stay Put. Its reason is "Fill is off".
4. Undo puts Notepad back.

Harm. A pinned window leaves its cell, though the owner set the pin. The status line does not name the move, so the owner may not notice it.

Shot. 22-filloff-fewer-columns.png

Likelihood. Unmeasured. Any change to fewer columns with Fill off reaches this.

Recovery. Undo. The walk found that it works.

Fix. Not chosen.
