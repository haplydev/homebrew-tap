# AGENTS.md

## Rules

- Do not commit `.hagos/` files, and do not post on GitHub yourself (no `gh pr comment`, `gh pr review` or `gh api` writes). `hagos ship` pushes and posts for you.
- Before you write what a tool does (a command, a flag, which files it loads) in a doc, commit message or PR text, check it in the version in use: read its `--help`, docs or source, or run it if that changes nothing on the machine (so not `hagos usage --uninstall`). In the PR text, say how you checked each claim, and which ones you could not check.
- In install and uninstall steps, write `a && b` only when you know that `a` exits 0 also when it has nothing to do. If not, put them on two lines.

## Notes on this repo

- This tap is for Hagos now, but it may get more apps later. Write README text and other repo-wide docs so they work for several apps, and keep Hagos-specific text in the Hagos section.
