# Maintaining the Chemecon site (notes for the maintainer)

Reference notes for the next developer, written from the code as of December 2026.
Facts, not a tutorial. Editor-facing notes (Greek) are in `docs/guide/EDITOR_NOTES.md`.

## Architecture

```
 Editors (browser)            Developer (local)
       │                             │
  Pages CMS (app.pagescms.org)    git + hugo server
  reads .pages.yml                   │
       │  one commit per Save        │  git push (maintainer only)
       └──────────────┬──────────────┘
                      ▼
          GitHub repo, branch preview ──▶ Cloudflare Pages: preview site
                      │                   https://preview.chemecon-website.pages.dev
                      │  Publish button (publish.yml merges preview into main)
                      ▼
          GitHub repo, branch main ─────▶ Cloudflare Pages: live site
                      ▲                   https://chemecon-website.pages.dev
                      │
          nightly.yml, 03:00 UTC (rebuilds the live site)
```

- Hugo (pinned 0.171.0), no theme, no Node, no JS framework. Templates in `layouts/`,
  CSS and JS bundled by Hugo Pipes. Greek only (`locale = "el"`).
- No database, no server code, no cookies, no third-party requests (fonts self-hosted; videos
  load from YouTube/Vimeo only after a click).
- Everything editors change is front matter in `content/` or YAML in `data/`.

## Run it locally

1. Install Hugo 0.171.0 (the same version as `HUGO_VERSION` in Cloudflare).
2. `git switch preview`, then `git pull` (editors commit to `preview` through the CMS).
3. `hugo server`, then open http://localhost:1313/. `hugo server -D` also shows the style
   guide at /styleguide/.

Before every commit: `hugo --gc --minify` must build with zero warnings. To run exactly what
Cloudflare runs (in Git Bash): `SITE_URL=http://localhost/ bash build.sh`. The first run takes a
minute or more, because it resizes every photo; later runs reuse `.cache/`.

Never commit to `main`. Big or unfinished code changes go on their own branch: Publish puts
everything in `preview` live, and any editor can press it.

## Where things live

| Path | What |
|---|---|
| `hugo.toml` | Config: Greek, `buildFuture = true`, categories taxonomy served at `/actions/<key>/` (taxonomy list page disabled), 12 per page |
| `.pages.yml` | Pages CMS: media library, the `sections` block list (17 blocks), every collection and settings file. Labels and help text in English; content stays Greek |
| `content/_index.md`, `content/about/`, `contact.md`, `join.md` | Pages built from `sections:` front matter |
| `content/actions/` | Actions (one file each, URL = file name). `_index.md` = the /actions/ page |
| `content/categories/<key>/_index.md` | Action categories (taxonomy term pages). `chemexpo` has `build.render: never` and a `link` |
| `content/chemexpo/<year>.md` | ChemExpo editions. `_index.md` = the /chemexpo/ page |
| `content/team/`, `content/supporters/` | One file per person / supporter. `_index.md` cascades `render: never`, `outputs: [html]` (no single pages, no feed) |
| `content/styleguide.md` | Draft page with every section type; `hugo server -D` → /styleguide/ |
| `data/site.yml` | Name, slogan, tagline, email, social, form URLs, footer text |
| `data/menu.yml` | Main menu (one level of children) and the "Join us" button |
| `data/team.yml`, `data/supporters.yml` | Group order (and supporter group anchors). Must match the select lists in `.pages.yml` |
| `i18n/el.yaml` | Fixed interface strings used by templates (`T "key"`) |
| `archetypes/` | `hugo new` templates for actions, chemexpo, team, supporters, default page |
| `layouts/_default/baseof.html` | Page shell: head, skip link, header, main, footer |
| `layouts/partials/page-body.html` | Any page: title band unless the first section is a titled hero, then sections or Markdown |
| `layouts/partials/sections.html` | Loops `sections`, picks `sections/<type>.html`, wraps in `<section>` with background/spacing/anchor; skips empty output |
| `layouts/partials/sections/` | One partial per section type (17) |
| `layouts/actions/`, `categories/term.html`, `chemexpo/single.html` | Action list/single, category page, edition page |
| `layouts/partials/image*.html` | Upload → resized WebP srcset (`image-data.html`), `<img>` (`image.html`), existence check, lead-image crops (`image-opts.html`) |
| `layouts/partials/upcoming-items.html`, `event-span.html`, `event-date.html` | "Upcoming" logic and date formatting |
| `layouts/partials/link-url.html` | Editor link → URL (relURL for site paths; `join-form` / `partner-form` / `newsletter` → `data/site.yml`) |
| `layouts/partials/head/` | CSS bundle, fonts preload, meta/SEO, Open Graph, Organization JSON-LD, favicons, hero preload |
| `layouts/_markup/render-link.html` | Markdown links: same relURL treatment |
| `assets/css/` | `tokens.css` (all custom properties) + one file per component, imported in order by `main.css` |
| `assets/js/` | `main.js` (bundle entry), `menu.js`, `marquee.js`, `video.js`. Site works without JS |
| `assets/uploads/` | Editor uploads (Pages CMS media `input`); content stores `/uploads/…` |
| `assets/uploads/placeholders/` | Marked placeholder photos; delete once nothing uses them |
| `assets/images/logo/` | Logos; favicons are resized from `logo-badge-red-circle.png` (`head/favicons.html`) |
| `static/fonts/` | Self-hosted Roboto / Roboto Slab (woff2, Greek + Latin) and their licences |
| `tools/wp-import/` | One-off Python scripts that imported the old WordPress site (see its README) |
| `docs/context/` | Brief, DESIGN.md (palette/type, overrides design skills), homepage, content model, old site |
| [`docs/PLAN.md`](PLAN.md) | Plan, sitemap, old→new URLs, decisions per prompt |
| [`docs/guide/`](guide/) | Editor guides (Greek), one page per area + [`EDITOR_NOTES.md`](guide/EDITOR_NOTES.md), what editors can do in Pages CMS |
| [`docs/claude-project/`](claude-project/) | Knowledge of the editor-help Claude project on claude.ai (English; see below) |
| [`CLAUDE.md`](../CLAUDE.md) | Rules for the coding agent (see "Working with the agent") |
| [`prompts/`](../prompts/) | The build prompts 00–10 and `PROGRESS.md` |

Conventions that matter:
- Every internal URL goes through `relURL` / `.RelPermalink` / `link-url.html`, so the site works
  under `/<repo>/` and at a domain root.
- Image paths are `/uploads/x.jpg` in content; templates do `resources.Get` on `uploads/x.jpg`.
  A missing file renders nothing (no broken image, no build error).
- A section partial outputs nothing when its key field is empty; `sections.html` then drops the
  whole `<section>`.
- Supporters and team use `name`, not `title`, and `website`, not `url` (Hugo reserves `url`).

## Adding a section type

All in one commit (CLAUDE.md: partial + CMS block + guide, together or not at all):
1. `layouts/partials/sections/<type>.html`. Receives `dict "s" <section map> "page" <page>
   "index" <position>`. Read fields from `.s`. Output nothing when the key field is empty.
   Top comment: what it is and its fields.
2. `assets/css/<type>.css` (mobile-first, tokens only, no `!important`) and an `@import` in `main.css`.
3. `.pages.yml` → `components.sections.blocks`: a block whose `name` is exactly `<type>`, field
   names exactly as the partial reads them, English labels and descriptions, and the three shared
   fields `{ name: background, component: background }`, `spacing`, `anchor`.
4. `docs/guide/sections.md` (table row) and `docs/guide/EDITOR_NOTES.md` (section table).
5. A sample in `content/styleguide.md`; check `/styleguide/` with `hugo server -D`.
6. `hugo --gc --minify`: zero warnings.

No change is needed in `sections.html`: it finds the partial by name.

## Adding a content type

1. `archetypes/<type>.md` with every field and a comment line.
2. `content/<type>/_index.md` (the list page, usually with `sections:`). If items need no page
   of their own, copy the `cascade` / `outputs` block from `content/team/_index.md`.
3. Templates: `layouts/<type>/single.html` (and `list.html` if the list isn't built from sections),
   plus a card partial or section partial that lists them.
4. `.pages.yml`: a `collection` (path, `exclude: [_index.md]`, `filename`, `view`, fields with English
   labels and help text; an optional `alt` field next to every non-decorative image, since
   templates fall back to the title) and a `file` entry for the list page
   under «Pages».
5. Menu entry in `data/menu.yml` if it needs one.
6. Guide page in `docs/guide/` and a section in `EDITOR_NOTES.md`, same commit as the field changes.
7. Read the matching pagescms.org/docs page before writing new `.pages.yml` syntax.

Adding a team or supporter **group**: add it to `data/team.yml` / `data/supporters.yml` (with an
`anchor` for supporters) and to the select list in `.pages.yml` (collection field, and for
supporters also the `sponsors` block's `groups` options).

## Build and deploy (Cloudflare Pages)

Cloudflare project: `chemecon-website` (dash.cloudflare.com → Workers & Pages). It watches the GitHub
repo and builds on every push:

| Branch | Cloudflare environment | Address | Changes when |
|---|---|---|---|
| `main` | Production | https://chemecon-website.pages.dev | someone presses Publish, and every night |
| `preview` | Preview | https://preview.chemecon-website.pages.dev | an editor saves or the maintainer pushes |

- **Build:** Cloudflare runs `bash build.sh` and serves `public/`. The script stops if `SITE_URL` is
  empty, then runs Hugo with that address. A Save shows on the preview site after a minute or two.
- **Other branches** get a preview address too, unless this is limited in the branch settings.
- **Every preview address is public.** `static/_headers` only keeps `*.pages.dev` out of search
  engines (`noindex`); anyone with the link can open it.
- **Cache:** only `.cache/` survives between builds. `hugo.toml` puts processed images there and
  limits remote data to 10 minutes. It needs Settings → Build → Build cache turned on.
- **Limits (free plan):** 500 builds a month, one at a time. Every Save is a build, which is why
  editors are asked to save once when done.
- `static/_redirects`: real 301s for the old WordPress paths, copied from the `aliases`. It always
  wins over the alias, so if an action's file is renamed, change its line there too.
- **A build fails:** that site stays on its previous version. The log is in Cloudflare → the project →
  Deployments. Fix it on `preview` before anyone publishes, or the live build fails too.

### Settings in Cloudflare

Settings → Variables and Secrets. Production and Preview are filled in separately, so set both
variables in **both** environments:

| Variable | Production | Preview |
|---|---|---|
| `SITE_URL` | `https://chemecon-website.pages.dev/` (later `https://chemecon.org/`) | `https://preview.chemecon-website.pages.dev/` |
| `HUGO_VERSION` | `0.171.0` | `0.171.0` |

- `SITE_URL` ends up in canonical links, Open Graph, the sitemap and robots.txt. If it's missing, the
  build fails.
- Without `HUGO_VERSION` Cloudflare uses its own, older Hugo.
- A changed variable applies from the next build. To rebuild the live site now, run the nightly
  workflow by hand (below).

### Nightly rebuild and the deploy hook

- "Upcoming" is decided at build time (`now` in `upcoming-items.html`, `action-list.html`). Without a
  rebuild, a finished event would stay "upcoming" on the live site until the next Publish.
- `nightly.yml` calls a Cloudflare **deploy hook** at 03:00 UTC: a secret address that starts a build.
  By hand: GitHub → Actions → "Nightly Cloudflare build" → Run workflow.
- The hook is made in Cloudflare → the project → Settings → Build → Add deploy hook, with `main` as the
  branch to build. Its address is stored in GitHub → Settings → Secrets and variables → Actions, as
  `CF_DEPLOY_HOOK`.
- Anyone with the address can start builds, so never put it in the repo (it's public). If it leaks,
  delete the hook, make a new one and update the secret.
- If the secret is missing, the workflow still succeeds and only leaves a notice.
- Scheduled workflows run from the repo's default branch (`preview`). GitHub disables them after 60
  days without commits; re-enable in the Actions tab.

## Publish

The Publish button in Pages CMS (`actions` in `.pages.yml`) runs `publish.yml`, which merges `preview`
into `main`. Cloudflare then builds the live site. It can also be run from GitHub → Actions →
"Publish" → Run workflow.
- It publishes **everything** on `preview`: every editor's saves and any code pushed there.
- It never force-pushes. If there is nothing new, it says so and stops.
- The result and any error message are on the run's page in the Actions tab.

### When Publish reports a conflict

"The saved changes conflict with the live site": `main` has a commit that `preview` doesn't, and both
changed the same lines. That normally means someone committed straight to `main`. Nothing was
published or changed, and editors can keep saving. To solve it:

1. `git switch preview`, then `git pull`.
2. `git merge origin/main`. Git lists the files in conflict.
3. In each file, keep the right text and delete the `<<<<<<<`, `=======` and `>>>>>>>` lines. If both
   versions look right, ask the editor who saved it (`git log -- <file>`).
4. `hugo --gc --minify`: zero warnings.
5. `git add <files>`, `git commit`, `git push`.
6. Check the preview site, then press Publish again.

"GitHub refused the update of main" is something else: `main` changed meanwhile, or a branch
protection rule blocks the workflow. Try once more, then check the rules in the repo settings.

## Rolling back the live site

When something bad went live and can't wait for a fix:

1. Cloudflare → Workers & Pages → `chemecon-website` → **Deployments**.
2. In **All deployments**, find the last good **Production** deployment → three-dot menu →
   **Rollback to this deployment** → confirm. No build is needed. Preview deployments can't be used.
3. **Fix the cause on `preview` before the next build of `main`.** A rollback doesn't touch Git, so the
   next Publish or the nightly rebuild (03:00 UTC) puts the bad version back. Undo the bad commit
   with `git revert <hash>`, push, check the preview site, Publish.
4. If the fix takes longer: GitHub → Actions → "Nightly Cloudflare build" → three-dot menu → Disable
   workflow, and ask the editors not to publish. Enable it again afterwards.

Cloudflare deletes deployments older than 30 days, except the newest 100 and the live one.

## Moving hosts (org's own server, or chemecon.org)

- The built site is the folder `public/`: plain static files. Any web server can serve it.
- Build for the new address:
  `hugo build --gc --minify --baseURL https://chemecon.org/`. `hugo.toml` has `baseURL = "/"` and
  `build.sh` overrides it with `SITE_URL`; the absolute URL matters for canonical links, Open Graph, sitemap and
  robots.txt.
- chemecon.org on Cloudflare Pages: the project → Custom domains → add it, change `SITE_URL` for
  Production to `https://chemecon.org/`, then rebuild. No code change.
- Own server via CI: add a GitHub Actions workflow that runs `build.sh` on `main` and uploads `public/`
  (rsync/SFTP, secrets in repo settings), after Publish and every night. Pushes made by `publish.yml`
  don't trigger other workflows, so use `workflow_run`. Pages CMS keeps working: it only commits to GitHub.
- **Redirects:** old WordPress URLs are `aliases:` in front matter (122 of them, see `docs/PLAN.md`
  section 2). Hugo writes each as a small HTML page with a meta refresh and a canonical link, so
  they work on any static host. For real 301s on your own server, generate server rules from
  the aliases and drop the HTML ones (`disableAliases = true`).
- Check after moving: links under the new root, `sitemap.xml`, `robots.txt`, favicons, the 404
  page (`layouts/404.html` → `404.html`; configure the server to use it).

## Updating Hugo

- The version is set in Cloudflare: `HUGO_VERSION`, in both environments (now 0.171.0). Keep local
  Hugo the same.
- Steps: read the release notes for deprecations between versions → install the new version
  locally → `hugo --gc --minify` must have zero warnings (deprecations show as warnings) →
  `hugo server`, look at home, an action, a category, ChemExpo, team, supporters, /styleguide/
  (`-D`) → change `HUGO_VERSION` for Preview, push any template fixes, check the preview site →
  change it for Production, Publish.
- The standard (non-extended) build is enough: CSS is plain (css.Build), WebP encoding is built in.
  CLAUDE.md still says "Hugo (extended)".
- Processed images are cached in Hugo's cache folder (`hugo config | grep cachedir`), or in `.cache/`
  when built with `build.sh`; delete it if images look stale.

## Working with the agent (Claude Code)

- `CLAUDE.md` (repo root): the rules the agent reads every session. Stack, editor-friendliness
  rules, code style, commit style, what to ask about. Change it when the rules change.
- `prompts/NN-*.md`: one prompt per build step (00 hello world … 09 pre-launch review).
  Run one with "Run prompts/NN-….md". `prompts/PROGRESS.md` records status, commit ranges and
  open items; the agent updates it at the end of each session. It also holds a reusable
  "fix-up" prompt.
- **Always `git pull` first:** editors commit to `preview` through the CMS, so the local copy goes
  stale. Every prompt says so.
- **Push is blocked:** `.claude/settings.json` denies `git push`, `git remote set-url`,
  `git reset --hard`, `git rebase` (Bash and PowerShell). The agent commits locally; the maintainer
  reviews `git log` and pushes. Keep it that way.
- **Design skills:** authority order is `docs/context/DESIGN.md` > taste skill > impeccable.
  The taste skill (plugin `taste-skill:design-taste-frontend`) leads layout, hierarchy and the
  finish gate for any design change; impeccable is a second opinion (audit, critique, polish) and
  never overrides it on layout. Never `/impeccable init` or `/impeccable document`, no live mode, no second DESIGN.md or
  PRODUCT.md. impeccable is vendored in `.claude/skills/impeccable/` with its agents in
  `.claude/agents/`. Its design hook is **off** (`.impeccable/config.json` → `hook.enabled: false`);
  that file also ignores the "overused font: roboto" rule, because Roboto is the brand font.
- Commit style is part of the documentation: small commits, plain imperative subjects ≤ 50 chars,
  no prefixes; images and imported content in their own commits.

### The editor-help Claude project

Volunteers ask a claude.ai project how to do things in Pages CMS. It syncs `docs/claude-project/`,
`.pages.yml`, `data/site.yml`, `data/menu.yml` and `content/categories/` from GitHub and only reads
them (setup in `docs/claude-project/README.md`).
- The agent updates the notes only at the end of a session: say "changes done" (or similar, in
  English or Greek) and it checks what changed for editors since the notes were last touched,
  updates `02-editor-reference.md` (and `01` if needed) and commits `Update Claude project notes`.
  The rule is in `CLAUDE.md`.
- The project doesn't sync by itself: after pushing, open it on claude.ai → project knowledge →
  the repository → **Sync now**.

## Reading the git history

`git log --reverse --oneline`. Commit ranges per prompt are in `prompts/PROGRESS.md`; each prompt
ends with an "Update progress" commit, and decisions are recorded in `docs/PLAN.md` in commits
named "Record … decisions".

| Range | What |
|---|---|
| 81860d4..983785f | Project notes, CLAUDE.md, hello-world site, deploy workflow, first `.pages.yml` (prompt 00) |
| 0a4c14e..145ad71 | Build plan, sitemap, decisions (01, 01b) |
| 482315e..41c7116 | Scaffold: header, menu, footer from `data/` (02) |
| 1ac803f..f77c57c | Design system: tokens, fonts, section partials, style guide (03) |
| fd59240..7f3020e | Content types: actions, categories, ChemExpo, team, supporters, pages (04) |
| 95f2723..dc64b8b | Pages CMS configuration in Greek (05) |
| acc6337..07e80ad | WordPress import: scripts first, then images and content in separate commits (06) |
| 38ae132..9fc146f | Links, SEO, accessibility, speed, audit fixes (07) |
| 6ed9c0b..6d72a9f | These notes (08) |
| 3e60d89..f031ef8 | Pages CMS labels switched to English; content stays Greek |

Editors' saves are titled "Add / Update / Delete / Rename <file> (<editor name>)" (`commit.templates`
in `.pages.yml`); older ones end in "(via Pages CMS)".
To see why a line is the way it is: `git log -L <start>,<end>:<file>` or `git blame`, then read
that commit's body.
