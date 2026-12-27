# CLAUDE.md — project rules for the agent

You are building the new website for **{{ORG_NAME}}**, a nonprofit. The people
who will maintain it after launch are **not programmers**. Every decision
optimises for: (1) volunteers can add/edit/remove content without touching
code, (2) a future developer can read the repo and its history and understand it.

## Read first, every session
- `docs/context/BRIEF.md` — who the org is, goals, audience, languages
- `docs/context/DESIGN.md` — palette, type, tone, references (THIS OVERRIDES the taste skill's own palette/font picks)
- `docs/context/HOMEPAGE.md` — menu and homepage the team asked for (sketch in `assets/sketches/`)
- `docs/context/CONTENT_MODEL.md` — content types, fields, URLs
- `docs/context/OLD_SITE.md` — what exists today and what must be migrated
- `docs/PLAN.md` — the agreed build plan (created in prompt 01)
- `prompts/PROGRESS.md` — what's done

Only read `docs/context/assets/` files when the current task needs them.

## Stack (decided — don't change without asking)
- **Hugo (extended)**, no external theme. Our own templates live in `layouts/`,
  styles in `assets/css/` processed by Hugo Pipes. No Node build step, no
  Tailwind, no JS framework. Vanilla JS only where it earns its place.
- **Pages CMS** (pagescms.org) for editing, configured by `.pages.yml` at the repo root.
  Editors never see Markdown files or Git. Before changing `.pages.yml`, read the
  relevant page of pagescms.org/docs — don't write its syntax from memory.
  Editors commit to `preview` through the CMS, so run `git pull` before starting work.
- **Hosting now:** Cloudflare Pages, which runs `build.sh`. **Later:** the org's own
  server. So: nothing the site needs may depend on Cloudflare (`static/_headers` and
  `static/_redirects` are extras); all internal links via `relURL`
  / `.RelPermalink` so the site works under a sub-path AND at a domain root.
- Fonts and images are self-hosted. No Google Fonts CDN, no trackers, no cookies
  (GDPR — the org is in the EU).

## Design skills
Authority: `docs/context/DESIGN.md` > taste skill > impeccable. If they disagree, follow
that order and say so in the session summary.
- **Taste skill** (plugin `taste-skill:design-taste-frontend`) leads every design change:
  layout, hierarchy, spacing, imagery and the finish gate. Two adaptations:
  1. Palette, fonts and logo come from `docs/context/DESIGN.md`, not from the skill.
  2. The skill expects plain HTML; run its checks against Hugo's built output
     (`hugo --gc --minify` → `public/`, or `hugo server`'s URL).
- **impeccable** is a second opinion (audit, critique, polish), run after the taste skill.
  It never overrides the taste skill on layout. Never run `/impeccable init` or
  `/impeccable document`, never use its live mode, never create `PRODUCT.md` or a second
  `DESIGN.md`. Context lives in `docs/context/`.
- It's a nonprofit, not a tech product: no shaders, no scroll-jacking, no gratuitous
  animation. Respect `prefers-reduced-motion`.

## Editor-friendliness rules
- Pages are built by editors from a **section library** (CONTENT_MODEL.md). Every section
  type = one partial in `layouts/partials/sections/`, one block in `.pages.yml`, one page in
  `docs/guide/`. Add all three together or not at all.
- Everything an editor might change (menus, footer text, contact info, social
  links, homepage sections, partner logos) lives in **content or `data/` files
  exposed in `.pages.yml`** — never hard-coded in templates.
- Every content type has an archetype and a matching `.pages.yml` collection,
  with field labels and help text in the editors' language.
- Images: editors upload one image; templates handle resizing (Hugo image
  processing), `alt` text is a required field.
- Missing optional fields must never break the build or leave empty boxes.
- When you add a content type or editable field, update `docs/guide/` in the same commit.

## Code style
- Small, named partials (`layouts/partials/…`). Comment the *why* at the top of
  each template in one or two lines.
- CSS: custom properties for all tokens in `assets/css/tokens.css`; one file per
  component; mobile-first; no `!important`.
- Accessibility: semantic HTML, visible focus, contrast ≥ 4.5:1, skip link,
  labelled forms, `lang` attribute correct.
- `hugo --gc --minify` must build with **zero warnings** before every commit.

## Git — small commits a person can read
The history is documentation for a human reading `git log` later. Commit the
way a careful developer does by hand: often, small, plainly named.
- **Small:** one small step per commit — usually 5–60 changed lines, rarely
  more than ~100. If a task is bigger, split it into steps (e.g. "Add header
  markup", then "Style the header", then "Add mobile menu toggle").
  Exceptions: imported content and binary files (images, fonts) — commit those
  on their own, never mixed with code.
- **Subject:** short, plain English, imperative, no prefixes, no emoji,
  ≤ 50 characters. Good: `Add footer with contact details`. Bad:
  `feat(layout): implement comprehensive responsive footer component`.
- **Body:** usually none. Add one or two plain sentences only when the *why*
  isn't obvious from the diff. No bullet lists of files, no "This commit…".
- Each commit builds on its own.
- **Branches:** work on `preview` (`git switch preview`, then `git pull`). Never commit to `main`:
  it is the live site, and only the Publish button changes it.
- **Big or unfinished code changes go on their own branch**, made from `preview` and merged back
  when finished. Any editor can press Publish at any moment, and it puts everything in `preview` live.
- Never commit `public/`, `resources/_gen/`, `.hugo_build.lock`, `node_modules/`, secrets.
- **Never push.** Never rewrite history. The maintainer reviews and pushes.
- End each session by listing the commits you made (hash + subject) and
  anything the maintainer should look at manually.

## Claude project notes (`docs/claude-project/`)
These files are what Chemecon's editor-help Claude project knows (synced from GitHub, together
with `.pages.yml`, `data/site.yml`, `data/menu.yml` and `content/categories/`). Wrong notes mean wrong answers to editors, so keep them true.
- Don't edit them during normal work. Update them only when the user signals that the work or the
  session is ending, in any wording or language: "changes done", "done", "finished", "that's all",
  "the session is over", "let's wrap up", "end of session", "τέλος", "τελείωσα", "έτοιμο",
  "τελειώσαμε", "κλείνουμε". If unsure whether they mean the end, ask once.
- Never write current values that editors can change in Pages CMS (settings, menu items, categories,
  other content) into `docs/claude-project/`. Describe how the field works and point to the data file
  instead, e.g. "see `data/site.yml`".
- On that signal:
  1. Find the last commit that touched `docs/claude-project/`
     (`git log -1 --format=%h -- docs/claude-project/`) and look at everything since
     (`git log --oneline <hash>..HEAD`, `git diff <hash>..HEAD --stat`). Include commits made
     through Pages CMS.
  2. Decide what changed **for editors or for how the site works**: `.pages.yml` (labels, fields,
     options, help text), section partials, rich-text snippets, image options, "upcoming" logic,
     team/supporter groups in `data/`, how the menu works, deploy schedule, limits and pitfalls, workflow.
     Content edits (new actions, members, photos, settings, menu items, categories) don't count.
  3. Update `02-editor-reference.md` (and `01-how-the-site-works.md` if the workflow or architecture
     changed). Use labels exactly as in `.pages.yml`. Change only what's affected. Set the "as of"
     line in `02` to today's date and the current HEAD hash.
  4. Commit only those files, as their own commit: `Update Claude project notes`.
  5. If nothing editor-facing changed, change nothing and say so.
  6. Finish by telling the user: push, then click **Sync now** in the claude.ai project.
- Never edit `00-how-to-answer.md` or `README.md` there unless the user asks.

## When unsure
Ask instead of guessing for: anything affecting URLs, content structure,
legal/privacy text, or the org's name/claims. For purely visual details, decide,
and note the decision in the session summary.
