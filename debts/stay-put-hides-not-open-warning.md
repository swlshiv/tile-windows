# At 1440x900 the Stay Put panel covers the "Not open" warning

Decision: bay list (`bay-list`). It sets how the Windows That Stay Put list uses its width.
Walk: run ux-walk-224599, design reviewer, headless, fixture windows, 2026-11-30 15:16 CST.
Recorded 2026-11-30 15:18 CST.

What happens. At 1440x900 in the light theme, the Windows That Stay Put panel covers the warning "Not open: Outlook (new)". The owner cannot read the warning.

Steps.
1. Open the app at 1440x900, light theme.
2. Look at the Stay Put panel. It covers the "Not open: Outlook (new)" warning.

Harm. The owner cannot see that Outlook (new) is not open.

Shot. 01-open-1440-light.png

Likelihood. Unmeasured. It shows on open at this size.

Recovery. Not tested.

Fix. Not chosen.
