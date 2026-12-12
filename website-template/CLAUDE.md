@AGENTS.md

## Claude only

- The agent team lives in `.claude/agents/`. Start any multi-step task with the
  `orchestrator` agent; finish every change with `qa-security-reviewer`.
- On GitHub, `@claude` in an issue or PR runs `.github/workflows/claude.yml`, which starts
  as the orchestrator.
- Branch as `claude/<issue>-<slug>` and label the issue `owner:claude` before you start
  (see "Working together" above). When the PR is ready, comment `@codex review` on it.
