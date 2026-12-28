# Conventional Commits

Every commit message follows Conventional Commits 1.0.0. Commit messages stay one line, so only the header
is used; there is no body or footer.

## Format

```
<type>[optional scope][!]: <description>
```

Examples:

```
feat(chat): add message deletion for moderators
fix(push): skip player pushes for finished events
docs: describe worktree setup in README
refactor(scraper)!: drop the legacy Mackolik source
```

## Rules

- The message MUST start with a type (a noun such as `feat` or `fix`), followed by an OPTIONAL scope, an
  OPTIONAL `!`, and a REQUIRED colon and space.
- `feat` MUST be used when the commit adds a new feature.
- `fix` MUST be used when the commit fixes a bug.
- Other types MAY be used, e.g. `docs: update ref docs`. Common ones: `build`, `chore`, `ci`, `docs`,
  `style`, `refactor`, `perf`, `test`.
- A scope MAY follow the type. It MUST be a noun describing a section of the codebase, in parentheses,
  e.g. `fix(parser):`.
- The description MUST come immediately after the colon and space. It is a short summary of the code
  changes, e.g. `fix: array parsing issue when multiple spaces were contained in string`.
- A breaking change MUST be marked with `!` immediately before the colon, e.g.
  `feat(api)!: drop v1 endpoints`. The description then describes the breaking change.
- Types and scopes are not case-sensitive; write them in lowercase for consistency.

## Not used here

The spec also allows a longer free-form body, starting one blank line after the description, and footers
one blank line after the body (git-trailer style tokens such as `Acked-by: Jane` or `Refs #133`). A breaking
change can instead be marked with an uppercase `BREAKING CHANGE: <description>` footer (`BREAKING-CHANGE` is
a synonym). These need a multi-line message, so they are not used; mark breaking changes with `!` instead.
