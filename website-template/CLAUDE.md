# Strongbox website

Website for **SB HYBRID PERFORMANCE / MALLORCA**: a box in Mallorca for people who want
to lift and race, with an open CrossFit floor and dedicated sled lanes.

The AI agent team lives in `.claude/agents/` (installed from the Strongbox-Agents repo;
edit agents there, not here). Start any multi-step task with the `orchestrator` agent.

## Commands

<!-- The architect fills these in when the site is scaffolded. -->
- Install: `npm install`
- Dev server: `npm run dev`
- Build: `npm run build`
- Test / checks: `npm test`

## Working rules

- Small pull requests, one task each. `qa-security-reviewer` reviews every change.
- Never invent business facts (prices, timetable, address, coach names). Write
  `TODO(owner): ...` and list it in the PR.
- Production deploys, domains/DNS, paid services, and anything that emails or charges
  real people need the owner's (Daniel's) explicit go-ahead.
- No secrets in the repo. Env var names go in `docs/architecture.md`.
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
