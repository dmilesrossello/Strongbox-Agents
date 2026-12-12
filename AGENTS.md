# Strongbox agent stack

This is the shared operating guide for Codex and Claude. The companion [Strongbox-Website repository](https://github.com/dmilesrossello/Strongbox-Website) owns site source and website issues. This repository owns the role briefs and collaboration workflow.

## Role briefs

The full brief for each role is in `agents/<role>.md` (installed in the website repo as `.claude/agents/<role>.md`). Codex: follow that file as your brief and ignore its YAML header, which is Claude-only config. The table below is the summary.

| Role | Assignment | Required handoff |
| --- | --- | --- |
| Orchestrator | Turn the brief into acceptance criteria, order dependent tasks, and assign an owner and reviewer. Resolve conflicts and track launch decisions. | Prioritized issues with owners, dependencies, and acceptance criteria. |
| Architect | Define site structure, hosting, integration boundaries, and data flows. Choose the simplest design that meets the brief. | Decision record with tradeoffs, dependencies, and validation steps. |
| Designer | Design the mobile and desktop journeys, Spanish and English copy, and accessible interactions using the supplied brand guide. | Page layouts, component states, copy, and an asset list with approval status. |
| Frontend developer | Implement the responsive site and bilingual navigation. Verify keyboard interaction, links, and locale metadata. | A PR with preview instructions and evidence for each acceptance criterion. |
| Backend developer | Implement APIs, storage, and authentication when a feature requires them. Define errors, validation, and permissions with the frontend owner. | API contracts, configuration names, migration instructions, and tests for success and failure paths. |
| QA and security reviewer | Independently review the diff, exercise critical journeys, check accessibility and permissions, and verify fixes. | Findings with severity, affected code, expected behavior, and retest evidence. |
| DevOps engineer | Configure hosting and deploys as recorded in the website's `docs/architecture.md`, record the source revision, verify the live preview, and document rollback. | Deployment URL, commit SHA, verification results, and rollback steps. |

A role is an assignment for the current task. One assistant can cover several roles. Use the other assistant for independent review when available.

## GitHub handoffs

1. Start from an issue in the repository that owns the change. Record the role, implementation owner, reviewer, dependencies, and acceptance criteria. Keep one implementation owner per issue.
2. Update from the default branch and work on a dedicated branch such as `codex/12-bilingual-nav` or `claude/12-bilingual-nav`. Check for an existing branch or PR before starting.
3. Open or update a pull request and link the issue. Paste the handoff below into the PR description. Include exact verification commands and note any checks still pending.
4. Give the other assistant the PR URL and the intended next action. Review the current PR head. Record findings on the PR when authorized, then return the change to its owner for fixes.
5. Update the handoff after fixes. Daniel merges; neither assistant merges or deploys to production without his explicit go-ahead. Record the deployed revision and preview URL in the PR.

Both repositories are public. Keep credentials, private source documents, and unpublished brand assets in their authorized locations. Use environment or hosting secrets for credentials. Record references and approval status in GitHub.

## Handoff template

```markdown
## Handoff
- Issue and PR
- Role, implementation owner, and reviewer
- Branch and current commit
- Acceptance criteria and status
- Decisions and files changed
- Verification commands and results
- Open questions or blockers
- Next action and owner
```

## Starting a session

Give Codex or Claude the issue URL, role, and intended outcome. Ask it to read this guide and existing pull requests before making changes. For review, give it the PR URL and ask it to verify the criteria against the current head.
