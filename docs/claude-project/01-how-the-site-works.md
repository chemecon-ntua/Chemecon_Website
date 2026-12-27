# How the Chemecon website works

A plain-language overview, for explaining things to editors and for background.

## The big picture

```
Editor (browser) ──Save──▶ Pages CMS ──commit──▶ GitHub repository (main)
                                                      │
                                     GitHub Actions: "Build and deploy" (Hugo)
                                                      │
                                                      ▼
                                          Live website (GitHub Pages)
```

1. An editor changes something in **Pages CMS** (app.pagescms.org) and clicks **Save**.
2. Pages CMS saves that change into the site's **GitHub repository** as a **commit**.
3. **GitHub Actions** notices the new commit, runs **Hugo** to build the website, and publishes it.
4. About **1–2 minutes** later the change is live. (Refresh the page; phones may show a cached
   older version for a bit.)

The site is also rebuilt automatically **every night at 03:00 UTC** (05:00 or 06:00 Greek time),
so date-based things like "upcoming actions" stay correct even when nobody saves anything.

## What the site is built with

**Static site.** The site is plain pages (HTML, CSS, images). There is no database or server code
like WordPress had. This makes it free to host, fast, and hard to break or hack.

**Hugo** is the program that turns content files plus templates into the finished pages. The
templates (the "frame": header, menu, footer, the look of every section) were written specifically
for Chemecon; there is no ready-made theme. Content lives as text files (Markdown with fields at
the top) and data files (YAML) in the repository. Hugo also resizes and crops every uploaded photo
automatically into web-friendly sizes (WebP).

**Pages CMS** is a free web app that gives editors forms instead of files. What the forms contain
(which fields, labels, help text, options) is defined in one configuration file in the repository,
`.pages.yml`. Editors only see and change what that file allows. The CMS interface is in English;
the site content is in Greek.

**The page builder.** Most pages are made of **sections** (Hero, Text, Text + image, Photo gallery,
FAQ, etc.). Editors add, fill, reorder and remove sections on each page. The developer built the
frame and the library of section types; editors can't create new section types or free-style
colours and fonts. That keeps the site consistent no matter who edits it.

## Git and GitHub, in short

**Git** records the full history of the site's files. Every save is a commit: a snapshot of what
changed, with a short message, a time and who made it. Nothing saved is ever truly lost; any earlier
version can be brought back.

**GitHub** is the website where the repository (the project folder plus its history) lives online.
It also runs the automatic build (GitHub Actions) and currently hosts the live site (GitHub Pages).
The repository is **public** (github.com/chemecon-ntua/Chemecon_Website), so everything in it, including
the save messages, can be seen by anyone.

In this project:
- Every **Save** in Pages CMS is one commit, with a message like
  `Update 2027-01-aspen-workshop.md (Maria)`. The name in brackets is the name the editor set in
  their Pages CMS profile. Editors can't write their own messages.
- Editors' **email addresses are not published**; saves are made by the Pages CMS app on their behalf.
- The developer's code changes also arrive as commits. Code is written with help from an AI agent
  (Claude Code) in small steps, and the maintainer reviews everything before it's published.

## Who can do what

| Role | How they sign in | Can do |
|---|---|---|
| **Collaborator** (most editors) | The email address the invitation was sent to | Edit, create, rename, delete content and photos that the CMS shows |
| **Manager** | "Sign in with GitHub" (needs write access to the repository) | Everything collaborators can, plus invite/remove collaborators |
| **Maintainer** | GitHub + local tools | Code, templates, CMS configuration, new pages/sections/groups, fixing failed builds, restoring old versions |

## If something goes wrong

- **A build fails** (e.g. a bad file was uploaded): the live site simply **stays on the previous
  version**; nothing breaks publicly. The change just doesn't appear. Collaborators can't see build
  errors. If a change hasn't appeared after ~5 minutes, tell the maintainer.
- **Undo:** Pages CMS has no history or "restore" button. For small mistakes, fix and save again.
  If something was deleted or you're not sure what changed, tell the maintainer **which page and
  roughly what time**; they can restore it from the Git history.
- **Two people edited the same thing at once:** Pages CMS shows both versions field by field and
  asks which to keep before saving.
- **Unsaved changes** are kept as a draft only in that browser on that device. They don't sync to
  other devices, and nobody else sees them.

## Hosting and address

The site is currently published through GitHub Pages; it will move to the root of chemecon.org.
Old WordPress addresses are redirected to the new ones. The old WordPress site's content (actions,
team members, supporters) was imported into the new site.
