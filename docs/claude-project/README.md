# Context for the Claude project (editor help)

These files are the knowledge of Chemecon's claude.ai project "Chemecon website: editor help",
where volunteers ask how to do things in Pages CMS. That Claude only reads them; it never changes them.

| File | Contents |
|---|---|
| `00-how-to-answer.md` | Rules for the project's Claude |
| `01-how-the-site-works.md` | Plain-language overview of the site, the CMS, Git/GitHub, publishing |
| `02-editor-reference.md` | Everything editors can change, with exact CMS labels |

The project also syncs `/.pages.yml` from the repo root, so it always sees the real CMS labels,
and `/data/site.yml`, `/data/menu.yml` and `/content/categories/`, so it can read the current settings,
menu and categories. The notes themselves never repeat those values.

## Keeping them current

- In Claude Code, say **"changes done"**, "the session is over" or similar at the end of a piece of
  work. The agent checks what changed
  for editors, updates these files and commits them (rule in `CLAUDE.md`). Then you push as usual.
- After pushing, open the project on claude.ai → project knowledge → the repository → **Sync now**.
  The project doesn't sync by itself.
- After editors change Settings, the menu or categories, anyone with access to the claude.ai project
  can click **Sync now**; no Claude Code needed.

## One-time setup on Chemecon's claude.ai account

1. Create a project, e.g. "Chemecon website: editor help".
2. Project knowledge → **+** → **GitHub** → paste `https://github.com/chemecon-ntua/Chemecon_Website`
   (you'll be asked to connect a GitHub account the first time).
3. In the file browser select only `docs/claude-project/`, `.pages.yml`, `data/site.yml`,
   `data/menu.yml` and `content/categories/`. Don't add the whole repo: it's large and makes every chat use more of the plan's limits.
4. Paste this into the project's **Instructions**:

   > You help Chemecon volunteers edit the Chemecon website in Pages CMS. At the start of every chat,
   > read 00-how-to-answer.md from the project files and follow it. Answer from the project files,
   > quote CMS labels exactly in English, reply in the user's language, give short numbered steps,
   > never invent buttons or options, and warn before risky steps. You only explain: never rewrite
   > or offer new versions of the project files; if they look outdated, tell the user to inform the
   > maintainer. Send anything editors can't do to the maintainer.
