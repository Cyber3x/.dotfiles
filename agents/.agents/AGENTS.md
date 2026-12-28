- when the user asks for a git commit, you write it as one line. Never mention any AI agents nor attribute AI
agents in the commit or the commit message (no `Co-Authored-By` or "Generated with" trailers).
- code comments explain the why: a reason, constraint or gotcha the code cannot show. The code already shows the
how, so leave that out. When unsure whether a comment is needed, ask the user.
- every commit message follows Conventional Commits. Before writing a commit message, read
  `~/.agents/conventional-commits.md` and follow it.
- every PR title and description follows `~/.pi/agent/pull-request-style.md`. Read it before writing or editing
  one.
- every PR you open is the user's own: assign it to them with `gh pr create --assignee @me`.
