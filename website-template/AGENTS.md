# Strongbox website

Shared rules for every AI assistant working on this repo (Claude and ChatGPT Codex) and
for people. Claude reads this through `CLAUDE.md`; Codex reads it directly.

Website for **SB HYBRID PERFORMANCE / MALLORCA**: a box in Mallorca for people who want
to lift and race, with an open CrossFit floor and dedicated sled lanes.

## Commands

<!-- The architect fills these in when the site is scaffolded. -->
- Install: `npm install`
- Dev server: `npm run dev`
- Build: `npm run build`
- Test / checks: `npm test`

## Roles

The team has seven roles: orchestrator, architect, designer, frontend-developer,
backend-developer, qa-security-reviewer, devops-engineer. The full brief for each one is
in `.claude/agents/<role>.md`.

- **Claude** runs them as subagents (`@claude` on GitHub starts the orchestrator).
- **Codex**: when given a role, read `.claude/agents/<role>.md` and follow it as your
  brief. Ignore its YAML header (that is Claude-only config).

The role briefs, `AGENTS.md`, `CLAUDE.md` and the Claude workflow are maintained in
[Strongbox-Agents](https://github.com/dmilesrossello/Strongbox-Agents) and copied here by
its `install.sh`. Change them there, not here.

## Working together (Claude + Codex)

1. **One issue, one owner.** Every change starts from an issue. Label it `owner:claude`
   or `owner:codex` before work starts. Don't start on an issue someone else owns.
2. **Own branches only.** Claude uses `claude/<issue>-<slug>`, Codex uses
   `codex/<issue>-<slug>`. Never push to `main` and never push to the other
   assistant's branch; leave review comments instead.
3. **Small PRs.** One issue per PR, linked with `Closes #<issue>`. Update from `main`
   before asking for review.
4. **Cross-review.** The assistant that did not write the PR reviews it:
   - Claude's PRs: comment `@codex review`.
   - Codex's PRs: comment `@claude review this PR as qa-security-reviewer`.
   The author fixes findings on its own branch.
5. **Daniel merges.** Neither assistant merges, deploys to production, or changes
   settings, secrets or DNS.
6. **Hand off in the PR**, not in chat, using the template below, so the other assistant
   can pick up from GitHub alone.

```markdown
## Handoff
- Issue and PR
- Role, implementation owner, and reviewer
- Branch and current commit
- Acceptance criteria and status
- Decisions and files changed
- Verification commands and results
- TODO(owner) items, open questions or blockers
- Next action and owner
```

## Working rules

- Never invent business facts (prices, timetable, address, coach names). Write
  `TODO(owner): ...` and list it in the PR.
- Production deploys, domains/DNS, paid services, and anything that emails or charges
  real people need the owner's (Daniel's) explicit go-ahead.
- This repo is **public**. No secrets, private documents or unapproved brand files in
  it. Env var names (never values) go in `docs/architecture.md`.
- Key docs: `docs/architecture.md` (stack + decisions), `docs/design/` (journeys, page
  specs), `docs/backlog.md` (open tasks).

## Brand (SB Brand Kit, pending owner approval)

Status: the kit is in owner review. Follow it, and flag anything you had to guess.
The logo is a redraw of the supplied badge; gym imagery in the kit is a concept, so the
site needs real photos.

**Colours** (tokens in `src/styles/sb.css`, copied from the kit's `Web/sb.css`)
- White `#FFFFFF`: base background
- Ink `#191919`: type and buttons
- Sand `#D8C5AE`: accents; logo on ink
- Taupe `#AB927A`: large decorative use only
- Grey `#595959`: secondary text on white
- Body text contrast at least 4.5:1. No sand or taupe text on white.

**Type**
- Headings: Barlow Condensed Bold, uppercase. Body: DM Sans 400; actions DM Sans 700.
- Mobile: headings 40/40, body 16/24, 24 px side margins, 8 px spacing steps,
  48 px buttons, left-aligned.
- Button: ink background, white text; hover sand background, ink text; full width
  under 600 px.

**Logos**: Monogram (favicon, avatars), Lockup (headers), Badge (large). Ink on white or
white on ink. Clear space = 1/4 of the SB height.

**Voice**: write like a coach. Name the movement, short lines, one clear next step.
One language per screen (ES and EN). Tagline **BUILD DIFFERENT** is always English, caps,
no full stop. Hero CTA "Ver horarios" / "View timetable"; first visit "Escríbenos" /
"Get in touch".

**Photos**: real coaches and members with consent, natural light, full movement in frame.
Vertical crops for mobile, horizontal for desktop.

## Code Review Rules

- Build and tests pass on the PR head.
- Brand: colours, type and spacing come from `src/styles/sb.css` tokens; no sand or
  taupe text on white; body contrast at least 4.5:1.
- Every page exists in ES and EN with matching structure and `hreflang` links.
- Accessibility: keyboard use, visible focus, labelled fields, alt text, 48 px targets,
  `prefers-reduced-motion`.
- No secrets, no invented business facts, no new third-party script without a note in
  `docs/architecture.md`.
- The PR stays inside its issue; flag unrelated changes.
