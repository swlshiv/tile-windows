# Merge grant

**Question.** Who may merge pull requests into main in this repo?

**Ruling (2026-10-22, owner).** Claude holds standing merge authority here. A change merges once it has passed the reviews the owner's rules require and its checks are green. The owner can withdraw the grant at any time.

**Green means (owner, 2026-12-03 13:30 CST).** The owner's words: "id say all the non excel stuff can go to github actions for free probs -- enable ci". CI on GitHub Actions for the non-Excel checks.

**Coordinator default (not the owner's words), 2026-12-03.**
- CI runs on windows-latest.
- Local-only checks sit behind an env flag, and the pull request that adds CI lists them.
- Local-only checks still run locally before a merge that changes the code they cover.
- Green is a passing PR run once CI lands on main. Until then it is a passing `test/run.ps1` on the merge head.

**With a merge queue on main (session default, 2026-12-24).** The suites run in the queue's run, so green also needs that run to pass.

**Why.** The owner gave the word in session. It removes the wait for a merge word on reviewed, green changes.
