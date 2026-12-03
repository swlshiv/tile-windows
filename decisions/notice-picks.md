# Notice picks the owner approved

Kind: build
Plan: docs/design/mockups/run-undo-notes.md#notification (windows)

**Question.** Which notice picks that Claude took for the owner under `run-undo` does the owner approve? They moved here from `claude-picks`.

**Ruling (owner, waiting page, 2026-12-03 12:35 CST).** Approved, as built or planned. Waiting-page items 4, 11, 12, 14 and 15.
- The plug-in notice's button reads "Remove This Setup". It removes the setup and remembers the no. PR 123's branch still draws "Don't Add This Setup" and must change.
- A toast shows when a read adds a setup; none shows for the first setup; it pops up like a run toast (PR 123, `setup-added-notice-notes`, items 1-3).
- "Show Old File" selects the bad file in Explorer; the toast body is plain text with no file name (PR 123, `config-bad-file-notice-notes`, items 2-4 and 7-8).
- A config upgrade that adds only fields, which switch off, shows no toast and so has no Undo (PR 123, `config-upgrade-notice-notes`, item 1). The owner chose this over a toast for every upgrade. It is his own exception to the 13:07 CST 2026-11-23 ruling in `run-undo`.
- A retired setup switch gets no Undo (PR 121). The owner chose this over restoring the switch. It is his own exception to the same ruling, since Undo would restore a dead field.

**Why.** The owner reviewed each pick on the waiting page and approved the pick as written.

**Date.** 2026-12-03.
