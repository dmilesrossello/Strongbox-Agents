# Who covers what

Source: *AI agents for building a website* (Website planning guide, 2 pages).
The guide recommends a seven-agent starter team led by an orchestrator, with specialist
areas added as the project grows. This repo implements the seven; each one also covers
the specialist areas below until that area needs its own agent.

| Area (from the guide) | Covered by now | Split out when... |
|---|---|---|
| **Planning** | | |
| Project manager | `orchestrator` | never; it is the orchestrator's job |
| Product manager | `architect` (audience, priorities) + `designer` (journeys) | features need regular prioritising with the owner |
| Software architect | `architect` | n/a |
| **Design** | | |
| UI/UX designer | `designer` | n/a |
| Visual designer | `designer` | many new graphics/illustrations are needed |
| Copywriter | `designer` | lots of pages, blog or regular ES/EN content |
| Animation designer | `designer` | the site gets rich interactions |
| **Development** | | |
| Frontend developer | `frontend-developer` | n/a |
| Backend developer | `backend-developer` | n/a |
| Database engineer | `backend-developer` | the site stores real member/booking data |
| Integration engineer | `backend-developer` | several services (booking, payments, email) are wired in |
| **Quality checks** | | |
| QA tester | `qa-security-reviewer` | n/a |
| Security engineer | `qa-security-reviewer` | sign-in, payments or member data go live |
| Code reviewer | `qa-security-reviewer` | review becomes the bottleneck |
| Accessibility specialist | `qa-security-reviewer` + `designer` | an accessibility audit is required |
| **Operations** | | |
| DevOps engineer | `devops-engineer` | n/a |
| SEO specialist | `devops-engineer` (technical) + `designer` (copy) | local search becomes a growth focus |
| Analytics specialist | `devops-engineer` | there are funnels to analyse (e.g. trial sign-up drop-off) |
| Performance engineer | `devops-engineer` | Core Web Vitals fail on mobile |
| Maintenance agent | `devops-engineer` | after launch, if updates pile up |
| Documentation agent | each agent documents its own work in `docs/` | the docs fall behind |

## Adding a specialist

1. Copy the closest agent in `agents/`, rename it, and narrow its `description` so the
   orchestrator can tell it apart.
2. Add it to the team table in `agents/orchestrator.md`.
3. Remove the area from the agent that covered it before.
4. Re-run `install.sh` against the website repo.

The guide also notes that a simple portfolio site can often be built by one developer.
For small changes, mention `@claude` with a plain request: the orchestrator should then
do the work with one or two agents rather than the full team.
