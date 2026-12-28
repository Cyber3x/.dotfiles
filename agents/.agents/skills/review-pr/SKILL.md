---
name: review-pr
description: Walk me through a PR one stop at a time, then report findings and a verdict.
disable-model-invocation: true
argument-hint: "PR link"
---

A PR review in three phases: **prepare** silently, give a **walkthrough** one stop at a time, then go into **findings** and a **verdict**. The user reviews the PR through you, so every claim you make must point to a `file:line`, a comment, or a query result.

## 1. Prepare

The input is the PR link. If the user didn't give one, ask for it.

Gather everything in one batch:

- The PR: `gh pr view <link> --json title,body,author,baseRefName,headRefName,files,commits,reviews,comments,statusCheckRollup`.
- The diff: `gh pr diff <link>`.
- Inline review threads, which `gh pr view` leaves out: `gh api repos/<owner>/<repo>/pulls/<n>/comments --paginate`.
- The YouTrack issue, found by the id in the branch name or body (`mcp__youtrack`).

Then do the **legwork**: everything an outsider needs to explain this change without guessing.

- Check out the head branch in a worktree (`worktree_create`, no `enter`) when the repo is local, and read each changed file in full, not only its hunks.
- Follow the change outward: callers of changed functions, the code that consumes the changed data, and the tests.
- **Prod data**: query `prod-replica` (read-only) for the rows, shapes and volumes the code touches. Before the first query, read the available skills or docs for Postgres and production log access; if you find none, ask the user. Use Sentry for errors the PR claims to fix.
- Other reviewers' comments: note which ones are resolved, which are still open, and which ones the code contradicts.

Preparation is done when you can state, with a citation for each, (a) how the system behaves today, (b) what is wrong with that or what is missing, (c) what the PR changes, and (d) the prod numbers behind (b). If a question stays open after the legwork, keep it as an open question for the walkthrough. Don't guess.

## 2. Walkthrough

Cut the PR into **stops**, ordered so that each stop builds on the one before:

1. **Why**: the problem or need, current state, the issue, and prod evidence.
2. **One stop per logical change**: follow the data or control flow, not the file order. Group hunks that belong together, even when they are in different files.
3. **Tests and rollout**: what is tested, migrations, flags, deploy order.

First show the list of stop titles only. Then present **one stop per message**:

- **Before**: what the code does today here.
- **Problem**: why that isn't enough.
- **Change**: what the PR does, with the key lines quoted with `file:line`.
- **Flags**: problems you see at this stop, one line each, marked ⚠. Also show what other reviewers said about this code.

End each stop and wait. Answer the user's questions and dig further when they ask. Move to the next stop only when the user says so. The walkthrough is done when the user has seen the last stop and confirms they're ready for findings.

## 3. Findings

Present each ⚠ flag again as a full finding, plus any new ones from the discussion. Include only issues that change behaviour, data, performance, or operability. Leave out style and taste.

For each finding:

- **What** goes wrong, with `file:line`.
- **Why it matters**: the consequence for users, data, or on-call.
- **Repro**: concrete steps, such as the input, the request, a command, or a query that finds an affected row.
- **Prevalence**: how often it happens in prod, measured on `prod-replica` or in logs (for example "41 of 1.2M events in the last 30 days", or "every match with a walkover"). If you can't measure it, say that, give an estimate, and give your reason. Prevalence sets how scary a finding is: a rare edge case ranks below a common path.

## 4. Verdict

Give your opinion: is the PR right, and is it the right approach? Then sort the findings by severity × prevalence into:

- **Must fix before merge**
- **Worth fixing, can follow up**
- **Acceptable risk**, with the reason

Findings stay in the chat. Post to GitHub only when the user asks.
