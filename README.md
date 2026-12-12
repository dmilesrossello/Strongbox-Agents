# Strongbox-Agents

The AI agent team that builds the Strongbox website
([Strongbox-Website](https://github.com/dmilesrossello/Strongbox-Website)) for
SB HYBRID PERFORMANCE / MALLORCA.

The team follows the *AI agents for building a website* guide: a seven-agent starter team
led by an orchestrator. The agents are [Claude Code subagents](https://code.claude.com/docs/en/sub-agents)
and run on GitHub through the [Claude Code GitHub Action](https://code.claude.com/docs/en/github-actions),
so you can drive them from issues and pull requests, or locally in Claude Code.

## The team

| # | Agent | Does | Model |
|---|---|---|---|
| 01 | [`orchestrator`](agents/orchestrator.md) | Sets priorities, assigns tasks, checks the pieces fit | opus |
| 02 | [`architect`](agents/architect.md) | Chooses the tools, defines how the site and services connect | opus |
| 03 | [`designer`](agents/designer.md) | User journeys, layouts, colour, type, ES/EN copy | sonnet |
| 04 | [`frontend-developer`](agents/frontend-developer.md) | Pages and interactive components, mobile and desktop | sonnet |
| 05 | [`backend-developer`](agents/backend-developer.md) | APIs, data, sign-in and permissions, integrations | sonnet |
| 06 | [`qa-security-reviewer`](agents/qa-security-reviewer.md) | Tests journeys, accessibility, security, code review | opus |
| 07 | [`devops-engineer`](agents/devops-engineer.md) | Hosting, deploys, monitoring, SEO plumbing, analytics | sonnet |

The specialist areas from the guide (SEO, copy, animation, analytics, performance,
database, integrations, maintenance...) are folded into these seven for now. See
[docs/roles.md](docs/roles.md) for who covers what and when to split one out.

```
                         orchestrator
   ┌──────────┬───────────┬───────┴──────┬──────────────┬─────────────┐
 Planning    Design     Development    Quality        Operations
 architect   designer   frontend-dev   qa-security    devops
                        backend-dev    -reviewer
```

## What's in this repo

```
agents/                      the seven agent definitions (source of truth)
website-template/            files installed into the website repo
  AGENTS.md                  shared rules for Claude + Codex, brand kit summary
  CLAUDE.md                  imports AGENTS.md + Claude-only notes
  .github/workflows/claude.yml   runs the team on @claude mentions
  .github/ISSUE_TEMPLATE/website-task.md
docs/roles.md                specialist areas -> agents
install.sh                   copies agents + template into a website checkout
```

## Set up (once)

1. **Install the agents into the website repo**
   ```bash
   git clone https://github.com/dmilesrossello/Strongbox-Agents
   git clone https://github.com/dmilesrossello/Strongbox-Website
   ./Strongbox-Agents/install.sh ./Strongbox-Website
   cd Strongbox-Website && git add -A && git commit -m "Add agent team" && git push
   ```
2. **Install the Claude GitHub App** on Strongbox-Website: https://github.com/apps/claude
3. **Add one secret** to Strongbox-Website (Settings → Secrets and variables → Actions):
   - `CLAUDE_CODE_OAUTH_TOKEN`: uses your Claude subscription. Create it with
     `claude setup-token` in a terminal. *(the workflow uses this by default)*
   - or `ANTHROPIC_API_KEY` from the Claude Console, then switch the commented auth
     line in `.github/workflows/claude.yml`.
4. **Copy the brand tokens**: put the brand kit's `Web/sb.css` at `src/styles/sb.css`
   and its `Fonts/` and `Logos/` under `public/` (the architect will confirm paths when it
   scaffolds the site).

## Use it

- **On GitHub**: open an issue with the *Website task for the agents* template (it already
  mentions `@claude`), or comment `@claude ...` on any issue or PR. The `orchestrator`
  plans the work, delegates to the specialists, has `qa-security-reviewer` check it, and
  opens a PR or replies in the thread.
- **Locally**: run `claude` inside the website repo. Ask for the orchestrator
  (`claude --agent orchestrator`) or name a specialist, e.g.
  *"use the designer agent to spec the timetable page"*.

A good first issue:

> @claude Scaffold the site: confirm the stack in docs/architecture.md, set up Astro with
> the brand tokens, ES/EN routing, a home page using the brand kit copy, CI and a GitHub
> Pages deploy.

## Working with ChatGPT Codex

Both assistants read the same rules: `AGENTS.md` in the website repo (Codex reads it
directly; Claude reads it through `CLAUDE.md`, which is just `@AGENTS.md` plus a few
Claude-only notes). The short version:

- One issue, one owner: label it `owner:claude` or `owner:codex`.
- Branches: `claude/<issue>-<slug>` and `codex/<issue>-<slug>`; nobody pushes to `main`
  or to the other's branch.
- Cross-review: `@codex review` on Claude's PRs, `@claude review this PR as
  qa-security-reviewer` on Codex's PRs.
- Daniel merges.

Codex needs write access to push: in GitHub → Settings → Applications → *ChatGPT
Codex Connector* → Configure, give it access to both repos. To push from the Mac
terminal, run `gh auth login` then `gh auth setup-git` once.

## Changing the team

Edit the files in `agents/` here, open a PR, then re-run `install.sh` against the website
repo. `install.sh` always refreshes the agents and leaves an existing `CLAUDE.md` and
workflow alone unless you pass `--force`.

## Decisions taken in this setup

- **Framework**: Claude Code subagents + Claude Code GitHub Action (v1). Fits a GitHub
  workflow with no extra infrastructure; the same agents work locally.
- **Agents copied, not linked**: the website repo gets its own copy in `.claude/agents/`,
  so the GitHub Action needs no access to this repo.
- **Proposed site stack** (the architect confirms or changes it): Astro static site,
  plain CSS on the brand tokens, ES/EN routes, GitHub Pages hosting, no backend until a
  feature needs one.
- **Guardrails**: no invented business facts (`TODO(owner):`), and production deploys,
  DNS, paid services or messages to real people need Daniel's go-ahead.
- **Brand**: `website-template/CLAUDE.md` summarises the SB Brand Kit, which is still
  pending owner approval. Update it there when the kit is approved.
