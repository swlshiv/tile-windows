# Merge grant

**Question.** Who may merge pull requests into main in this repo?

**Ruling (2026-10-22, owner).** Claude holds standing merge authority here. A change merges once it has passed the reviews the owner's rules require and its checks are green. The owner can withdraw the grant at any time.

**Green means (owner, 2026-12-03 13:30 CST).** The owner's words: "id say all the non excel stuff can go to github actions for free probs -- enable ci". CI runs on GitHub Actions (windows-latest) for every check a hosted runner can run. A check that needs something only this machine has stays local behind an env flag, and the pull request that adds CI lists those checks. Green is a passing PR run, not a local `test/run.ps1` run. Until CI lands on main, green is still a passing `test/run.ps1` on the merge head.

**Why.** The owner gave the word in session. It removes the wait for a merge word on reviewed, green changes.
