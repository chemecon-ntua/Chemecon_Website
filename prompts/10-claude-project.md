# Prompt 10 — Context files for the editor-help Claude project

Read `CLAUDE.md`, `prompts/PROGRESS.md`, `docs/claude-project/` (all files), `.pages.yml`,
`docs/guide/EDITOR_NOTES.md` and `docs/MAINTAINING.md`. Run `git pull` first.

> Small commits as in CLAUDE.md.

## Background

Chemecon has a claude.ai project where volunteers ask how to do things in Pages CMS. Its knowledge
is synced from this repo: `docs/claude-project/` plus `.pages.yml`. That Claude only reads the files.
The maintainer has put four files in `docs/claude-project/` (not committed yet):
`README.md`, `00-how-to-answer.md`, `01-how-the-site-works.md`, `02-editor-reference.md`.
`02` is an English version of `docs/guide/EDITOR_NOTES.md` plus general Pages CMS steps.

## 1. Check and commit the files

- Check `01` and `02` against the code as it is now (`.pages.yml`, `layouts/partials/sections/`,
  `layouts/partials/rich-text.html`, `data/*.yml`, `.github/workflows/deploy.yml`). Every CMS label
  must match `.pages.yml` exactly. Fix only what's wrong; don't restyle or reorganise.
- Leave `00-how-to-answer.md` and `README.md` as they are, apart from factual errors.
- Commit the files first as they are (`Add context files for the Claude project`), then any fixes as
  separate small commits.

## 2. Add the end-of-session rule to CLAUDE.md

Add this section to `CLAUDE.md`, just before "## When unsure" (one commit):

```markdown
## Claude project notes (`docs/claude-project/`)
These files are what Chemecon's editor-help Claude project knows (synced from GitHub, together
with `.pages.yml`). Wrong notes mean wrong answers to editors, so keep them true.
- Don't edit them during normal work. Update them only when the user signals that the work or the
  session is ending, in any wording or language: "changes done", "done", "finished", "that's all",
  "the session is over", "let's wrap up", "end of session", "τέλος", "τελείωσα", "έτοιμο",
  "τελειώσαμε", "κλείνουμε". If unsure whether they mean the end, ask once.
- On that signal:
  1. Find the last commit that touched `docs/claude-project/`
     (`git log -1 --format=%h -- docs/claude-project/`) and look at everything since
     (`git log --oneline <hash>..HEAD`, `git diff <hash>..HEAD --stat`). Include commits made
     through Pages CMS.
  2. Decide what changed **for editors or for how the site works**: `.pages.yml` (labels, fields,
     options, help text), section partials, rich-text snippets, image options, "upcoming" logic,
     team/supporter groups in `data/`, menu, deploy schedule, limits and pitfalls, workflow.
     Content edits (new actions, members, photos) don't count.
  3. Update `02-editor-reference.md` (and `01-how-the-site-works.md` if the workflow or architecture
     changed). Use labels exactly as in `.pages.yml`. Change only what's affected. Set the "as of"
     line in `02` to today's date and the current HEAD hash.
  4. Commit only those files, as their own commit: `Update Claude project notes`.
  5. If nothing editor-facing changed, change nothing and say so.
  6. Finish by telling the user: push, then click **Sync now** in the claude.ai project.
- Never edit `00-how-to-answer.md` or `README.md` there unless the user asks.
```

## 3. Point to it from the other docs

- `docs/MAINTAINING.md`: one short subsection on the Claude project (what syncs, the end-of-session
  rule, Sync now), and add `docs/claude-project/` to the folder table.
- `README.md`: one line under Documentation.
- One commit for both.

## 4. Finish

- Add a row to `prompts/PROGRESS.md` (`10 | Claude project context | done | <commits> | <notes>`).
- List your commits (hash + subject) and anything I should check by hand. Don't push.
