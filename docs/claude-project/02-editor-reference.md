# Chemecon website: editor reference for Pages CMS

Everything editors can change on the Chemecon site, with the exact labels shown in Pages CMS.
CMS labels are in English and quoted «like this» or **bold**. Greek text in «» is text that appears
on the website itself (e.g. «Έρχονται σύντομα»). Items marked **(unconfirmed)** were not checked in
the live app.

Source: the repository's code-checked editor notes (docs/guide/EDITOR_NOTES.md), the code and the official
Pages CMS docs (pagescms.org/docs), as of 27 December 2026 (commit 8e07a14).

This file describes how things work, not what is currently filled in. For current values see
`data/site.yml` (Site settings), `data/menu.yml` (Menu) and `content/categories/` (Action categories).

---

## 1. Pages CMS basics

### Signing in
- Address: **app.pagescms.org**, then open the Chemecon project.
- **Collaborators** (editors without GitHub): sign in with the **email address the invitation was
  sent to**, using the link in the invitation email.
- **Managers** (GitHub account with write access to the repository): **Sign in with GitHub**.
- On first sign-in Pages CMS asks for a **name** for the profile. That name appears publicly in the
  save history (the repository is public), so a first name or nickname is enough.
- There is a branch menu at the top; always edit on `preview` (the default), never on `main`.

### The sidebar
- **Pages**: the fixed pages of the site, each built from sections (§4).
- **Actions**, **ChemExpo**, **Team**, **Supporters**, **Action categories**: collections, i.e. lists
  of entries of one kind.
- **Settings**: «Site settings» and «Menu» (§5).
- **Media**: the photo library (§9).
- **Publish**: the button that puts all saved changes on the live site (§10).

### Editing and saving
1. Open an entry or page, change the fields. Errors show under the field.
2. Click **Save** once, when you're done, not after every small edit. The change shows on the preview
   site after a minute or two. It is **not live** until someone clicks **Publish** (§10).
- **Drafts:** unsaved changes stay in *this browser only* (you can close the tab and come back).
  Open the **Draft** badge in the editor, or **Overview → Drafts**, to download or discard a draft.
  Drafts don't sync to other devices.
- **Conflicts:** if someone else saved the same file while you were editing, Pages CMS shows the
  conflicting fields; pick a version for each, then save.

### Creating, duplicating, renaming, deleting entries
- In a collection: **New entry**, fill in, then **Create entry**. If the file name already exists,
  Pages CMS adds a number (e.g. `-1`).
- **Duplicate** (from a row in the list or the open entry's menu) starts a copy as a draft.
  Photos in the copy point to the same files.
- **Rename** and **Delete** are in the entry's menu (exact position unconfirmed). Renaming or
  deleting does **not** update links to that page elsewhere on the site.
- Editors **cannot write a commit message**; messages are automatic, e.g.
  `Add 2027-01-aspen-workshop.md (Maria)`, `Update …`, `Delete …`, `Rename … to …`.

### Inviting and removing editors (managers only)
1. Open the project → **Collaborators** → **Invite collaborator**.
2. Enter one or more email addresses (up to 50 at once) and send.
3. The person gets an email with a link and must sign in with that same address.
- Remove someone from the same **Collaborators** page. Collaborators can leave themselves via
  **Account → Shared projects → Leave**. Their past saves stay in the history.
- Collaborators can edit, create, rename and delete content and media the CMS shows. They can't
  change CMS settings or invite others.
- Tip from the docs: before inviting the team, invite yourself at a second email and make a test edit
  to see exactly what a collaborator sees.

---

## 2. Actions («Actions»)

One entry per action, in `content/actions/`, with its own page at `/actions/<file name>/`.

### New action
1. **Actions** → **New entry**.
2. Before saving, the CMS asks for the **file name** (suggests `<year>-<month>-<title>.md`). Write it in
   **Latin letters, lowercase, with hyphens**, e.g. `2027-01-aspen-workshop.md`. It becomes the page
   address; changing it later breaks old links.
3. Fields:
   - «Title» (required).
   - «Publish date» (required): all action lists are sorted by this, newest first.
   - «Event date»: when it happens. This decides whether the action counts as **upcoming**.
   - «Last day»: only for multi-day actions.
   - «Category»: a list taken from «Action categories». Without a category, the action appears only
     under «Όλες οι δράσεις» and in the «Most recent / Upcoming / Past» lists.
   - «Cover image» + «Alt text». Without a cover, the card shows the Chemecon hexagon.
   - «Summary»: up to 300 characters. Used on the card and as the intro of the page.
   - «Text»: the main text (rich text, see §4.4).
   - «Photos»: a list; each item has «Photo» + «Alt text».
   - «External link»: becomes a «Περισσότερες πληροφορίες» button.
4. **Create entry** / **Save**, then check the preview site and **Publish** (§10).
- The action's page shows 3 more actions of the same category at the bottom.

### Editing / deleting
- Edit: open the entry, change, **Save**.
- Delete: entry menu → **Delete** (exact position unconfirmed). The page leaves the live site at the next Publish.
  Its photos stay in the media library.

### "Upcoming" actions
- **Upcoming** = an action whose «Event date» (or «Last day») is today or later, and any ChemExpo
  edition whose «Date» (or «Last day») is today or later. Nearest first.
- "Today" is measured **when the site is built**. The live site is built on every Publish and every
  night at 03:00 UTC (05:00/06:00 Greek time), so a finished action drops out of "upcoming" the next
  morning. The preview site is built only when someone saves, so it may still show it.
- **«Publish date» does not affect "upcoming"; only «Event date» / «Last day» do.**
- Upcoming items appear: on the site's actions page, `/actions/` («Έρχονται σύντομα» block, first page only), in
  any «Action list» section set to «Upcoming (including ChemExpo)», and in any section
  «Two cards ("What's on now")».

### «Two cards ("What's on now")»: the one-card rule
- With **1 card** in «Cards»: the second slot fills **automatically** with the nearest upcoming action
  or ChemExpo (title, date, cover, summary or venue, «Διαβάστε περισσότερα» button). If nothing is
  upcoming, only your card shows.
- With **2 cards**: both show exactly as written; no automatic card.
- What counts is the **number of cards**, not whether they're filled in. To go back to automatic,
  **delete** the second card (an empty card can't be saved anyway).
- Other upcoming items show as a list «Έρχονται επίσης» under the cards.
- Each card: «Title», «Text», «Photos» (1–4, each with «Alt text» and «Focus»), «Button text»,
  «Button link».

---

## 3. Action categories («Action categories»)

- Fields: «Key» (required; lowercase Latin letters/numbers/hyphens; becomes `/actions/<key>/`),
  «Title» (required), «Description», «Tile photo», «Order», «Tile link».
- A new category automatically gets its own page and a tile (on the actions page and in every
  «Category tiles» section). It does **not** appear in the menu automatically: add it in **Settings → Menu**.
- **Don't change the «Key» of a category that has actions**: they lose their category.
- The «ChemExpo» category has no page of its own; its tile uses «Tile link» to open the
  ChemExpo page instead.
- The current categories are in `content/categories/` (one folder per category, named after its «Key»,
  with an `_index.md` inside).

---

## 4. Pages built from sections («Pages»)

**Pages** contains: «Home», «About Chemecon», «FAQ», «Actions (page)», «ChemExpo (page)»,
«Team (page)», «Supporters (page)», «Contact», «Join us».

Each page has: «Title» (required), «Description» (up to 155 characters, for Google and link
previews), and «Sections».

### 4.1 Working with sections
- **Add:** in «Sections», add a block and choose its type.
- **Reorder:** drag. Sections are collapsed; the summary shows "number. title".
- **Remove:** delete the block.
- If the first section isn't a «Hero (large photo)» with a title, the page automatically gets a title
  strip with the page «Title».
- A section missing its key field (see "Shows when" below) simply doesn't appear; the build doesn't break.
- **New pages can't be created from the CMS.** The maintainer sets them up.
- On «Actions (page)», your sections go **above** the fixed blocks («Έρχονται σύντομα», categories,
  «Όλες οι δράσεις»), and the title strip is always shown, even under a «Hero (large photo)».

### 4.2 Fields common to every section
- «Background»: White (default), Cream, Grey, Lavender, Navy, Red. Text colour adjusts by itself.
- «Spacing»: Normal (default) or Compact.
- «Anchor»: optional, one word in Latin letters (e.g. `partners`) so `/page/#partners` jumps there.
- «Button link» (where there is one) accepts: a page of the site (`/join/`), another site
  (`https://…`), an email (`mailto:…`), an anchor (`#anchor`), or one of the words `join-form`,
  `partner-form`, `newsletter`, which take their address from **Settings** (if that address is empty,
  the button doesn't show).
- «Alt text»: if left empty, the title is used.

### 4.3 Section types

| Section (as in the CMS) | Fields | Options | Shows when |
|---|---|---|---|
| Hero (large photo) | Title, Subtitle, Photo, Alt text, Focus, Button text, Button link | Style: Text on the darkened photo (default) / Text in a box, photo without a filter. Height: Full screen / Half screen (default Half screen) | it has a Title. Without a photo: navy background |
| Text | Title, Text | Width: Normal / Wide (two columns) | it has Text |
| Text + image | Title, Text, Photo, Alt text, Size, Shape, Focus | Photo position: Right / Left | it has Text. Without a photo: text only |
| Values / icons | Title, Introduction, Items (Icon, Title, Text) | Columns: 2, 3, 4 (default 4) | an Item has a Title or a Text. Without a Title: the text stands alone under the icon. Without an icon: hexagon |
| Category tiles | Title, Introduction | none (tiles come from «Action categories») | a category exists |
| Two cards ("What's on now") | Title, Cards (1–2: Title, Text, Photos 1–4 (Photo, Alt text, Focus), Button text, Button link) | one-card rule, §2 | there's a card or an upcoming action |
| Photo gallery | Title, Photos (Photo, Alt text, Focus) | Layout: Grid / Horizontally scrolling strip | it has a photo that exists |
| Sponsors | Title, Introduction, Groups, Featured only | Layout: Grid by group / Scrolling strip. Empty Groups = all | there's a supporter in the chosen groups |
| Action list | Title, Introduction, Which actions, Category, How many (default 6) | Most recent / Upcoming (including ChemExpo) / Past / From one category | a matching action exists |
| Team | Title, Introduction, Who to show | Current members, by team / Alumni, by year | members exist |
| ChemExpo editions | Title, Introduction, How many to show | empty = all, newest first | an edition exists |
| Call to action (buttons) | Title, Text, Button text + Button link, Second button text + Second button link | the second button is outlined | it has a Title |
| Video | Video link, Title, Image before playback, Focus | YouTube or Vimeo; loads only when play is pressed | the link starts with `http(s)://` |
| FAQ | Title, Questions (Question, Answer) | all answers shown open | a question has text |
| Timeline | Title, Items (Year, Title, Text, Photo, Alt text, Size, Shape, Focus) | shown in the order written, no sorting | an Item has a Year or Title |
| Numbers | Title, Numbers (Number, Caption) | none | a Number is not empty or 0 |
| Contact | Title, Text | email and social links come from **Settings** | Settings has an email or a social link |

Notes:
- «Team», alumni: one group per academic year, newest open; "2024-25" and "2024–25" count as the same;
  members without a year go under «Χωρίς χρονιά».
- «Sponsors», grid: each group gets its anchor (e.g. `#partners`); inactive supporters go in a closed
  «Παλαιότεροι υποστηρικτές». Strip: active supporters only; it scrolls only if they don't fit, with a
  pause button.
- «Action list» with «From one category»: shows nothing if «Category» is empty.
- For a video, use the «Video» section; embed code pasted into text is removed.

### 4.4 Photo options in sections («Size», «Shape», «Focus»)
All optional. **Empty = unchanged look.**
- «Size»: Small / Medium / Large / Full width. How wide the photo is in its place
  (Small ≈ 16rem, Medium ≈ 24rem, Large ≈ 36rem, never wider than its place). Empty = full width of its place.
- «Shape»: Original (no crop) / Square / 16:9 / 4:3. How it's cropped. Empty = the section's usual shape.
- «Focus»: Top / Center / Bottom. Which part is kept when cropped (e.g. Top for faces high in the
  photo). Empty = automatic ("most interesting" area).

| Section | Options available | Empty shape = |
|---|---|---|
| Hero (large photo) | Focus | fills the screen; on mobile portrait 4:5 |
| Text + image | Size, Shape, Focus | 4:3 |
| Timeline (each item) | Size, Shape, Focus | 3:2 |
| Two cards (each card photo) | Focus | 16:10 with one photo, square with 2–4 |
| Photo gallery (each photo) | Focus | 4:3 |
| Video («Image before playback») | Focus | 16:9 |

Size and Shape exist only where the photo stands alone; hero, cards, gallery and video have fixed
shapes, so only Focus. «Values / icons» icons have no options.

### 4.5 Rich text and the "/" menu
Applies to every formatted text field: «Text» in «Text» and «Text + image» sections, «Answer» in
«FAQ», and «Text» in «Actions» and «ChemExpo». The editor has **Editor** and **Source** views (same
content). Type `/` on an empty line and pick from the list.

- Built into Pages CMS: «Text», «Heading 1», «Heading 2», «Heading 3», «Bulleted list», «Numbered list»,
  «Image», «Table», «Quote», «Code block». **Don't use «Heading 1»**: the page title is already the
  only Heading 1. Start with «Heading 2».
- Chemecon's own snippets:

| In the "/" menu | Result on the site |
|---|---|
| Small image left / Small image right | Small photo left/right, text wraps around it. On mobile: narrow, on its own line |
| Medium image centered | Medium photo, centred |
| Full-width image | Photo across the full text width |
| Two images side by side | Two photos side by side, cropped 4:3 so they line up |
| Button link | Red button. Change «Button text» and its link (select the text → Link) |
| Note box | Note box with a line on the side; type inside it like normal text |

- **Adding the photo to a snippet:** the snippet arrives with the line «Replace this line with a
  photo: type / and choose Image.» Click at the **end** of that line, type `/`, choose «Image». The
  instruction line never shows on the site. Anything else typed inside the snippet becomes a caption
  under the photo. A photo snippet without a photo doesn't show at all.
- «Two images side by side» has two instruction lines: one photo in each.
- Two «Small image left/right» in a row: leave enough text between them (at least the photo's
  height), or a thin strip of text is squeezed between them. A heading always starts below them.
- The snippet «Button link» accepts the same as section buttons: `/join/`, `https://…`, `mailto:…`,
  `join-form` / `partner-form` / `newsletter`.
- A plain «Image» (outside a snippet) is shown full text width. All photos in text are resized
  automatically. For alt text: select the photo, fill «Image alt text», click «Save alt text».
- Several images can be pasted or dropped into rich text at once.

---

## 5. Settings: menu, footer, email, social, forms («Settings»)

**Settings** → «Site settings» and «Menu».

### «Site settings»
- «Name» (required): header, browser tab title, footer, ©.
- «Slogan»: already used in the homepage's browser tab title (the «Name», then `|`, then the «Slogan») and in data for Google.
  (Its help text in the CMS still says "will be used soon"; that's outdated.)
- «Tagline»: not used anywhere on the site at the moment.
- «Contact email»: footer and «Contact» section, as an email link. Empty = hidden.
- «Social media»: Instagram, Facebook, X (Twitter), LinkedIn, YouTube, Spotify. Full address
  `https://…`. Empty = hidden. Which ones are filled in: see `data/site.yml`.
- «Newsletter sign-up link», «Member sign-up form (Google Form)», «New partner form (Google Form)»:
  used in the footer («Συμμετοχή» column) and by buttons set to `newsletter` / `join-form` /
  `partner-form`. Empty = that link and those buttons are hidden. Which links
  are filled in: see `data/site.yml`.
- «Footer text» (up to 300 characters), «Footer sign-off» (a short line under it, e.g. a hashtag).
  Current texts: see `data/site.yml`.

### «Menu»
- «Menu items»: each has «Text» + «Link» (required) and an optional «Submenu» (same fields, one level).
  Reorder by dragging.
- Page links start with `/` (e.g. `/team/`); to a section with an anchor: `/supporters/#partners`.
- «"Join us" button» («Text» + «Link»): the red button at the end of the menu. Empty = not shown.
- The current menu items and button: see `data/menu.yml`.

---

## 6. Team and alumni («Team»)

One entry per person; no page of their own. File names are automatic (`member-<date-time>.md`).
- Fields: «Name» (required, as the member wants it shown), «Role», «Team group» (list), «Photo» +
  «Alt text» (without a photo: initials), «Academic year» (e.g. `2026-27`), «Alumni» (tick when they
  leave), «Order» (lower = higher up in the group; default 10).
- Team groups: General Coordinators, Coordinators, Marketing – Design, Marketing – Social Media,
  Marketing – IT, Marketing – Videography, Actions, Operations, Fundraising.
- Without a group (or an unknown one): listed under «Άλλα μέλη», at the end.
- Alumni: tick «Alumni». They leave the current members and appear under their academic year.
- Removing someone (e.g. they asked): **Delete**, then **Publish**; until then they stay on the live site.
- **Only with the member's consent** for name and photo.
- New team group: ask the maintainer.
- Start of a new academic year: tick «Alumni» for those who left, add new members, set the new
  «Academic year».

---

## 7. Supporters («Supporters»)

One entry per supporter; no page of their own.
- Fields: «Name» (required; also used as the logo's alt text), «Logo» (PNG with transparent
  background; without a logo the name is shown), «Link» (without it the logo isn't a link), «Group»
  (required), «Featured», «Active» (ticked by default), «Order» (lower = earlier, then alphabetical).
- Groups (CMS → title on site): Supporters → Υποστηρικτές, Partners → Συνεργάτες, Printed Materials,
  Product Sponsors, Institutions → Φορείς, Organisations → Οργανισμοί, Experience Sponsors → Χορηγοί
  Εμπειρίας, Media Sponsors → Χορηγοί Επικοινωνίας. New group: ask the maintainer.
- «Active» unticked: moves to «Παλαιότεροι υποστηρικτές» in its group.
- «Featured»: only matters in a «Sponsors» section with «Featured only» ticked. If no
  page has such a section, it has no visible effect. (Its CMS help text says "Shown in the homepage
  strip"; that's only true if the homepage has such a section.)

---

## 8. ChemExpo («ChemExpo»)

One entry per year (`content/chemexpo/<year>.md`), page at `/chemexpo/<year>/`.
- Fields: «Year» (required; becomes the file name and address), «Theme» (required; the title), «Date»
  (first day), «Last day», «Venue», «Participants» (free text, e.g. 500+), «Logo of the year» + «Alt
  text» (empty = "ChemExpo <year>"), «Cover image» + «Alt text», «Photos», «Edition website» (becomes
  a button), «Text».
- With a future «Date» it counts as upcoming (§2). It appears on the live site as soon as it's
  published (§10), even before its date.
- **Don't change «Year» after creating it** (it changes the address).

---

## 9. Photos and the media library («Media»)

- Upload from any photo field (or **Select** an existing one), or in **Media** (**Upload** or drag
  files in; **New folder** to organise). Files go to `assets/uploads/`; content stores `/uploads/<file>`.
  Photos imported from the old site are in the folders `actions/`, `team/`, `supporters/`.
- **Images only, up to 10 MB.** File names are made "safe" automatically (Latin letters, hyphens).
- If a name already exists: **Keep Both** (numbered copy), **Skip**, or **Stop**; **Apply to All**
  repeats the choice.
- Move / Rename / Delete: from the file's menu in **Media**. Afterwards, check content still points to
  the right file. **Deleting from Media does not check whether the photo is used somewhere.** A missing
  photo simply doesn't show; the build doesn't break.
- **Never upload SVG** (in any photo or logo field): Hugo can't resize SVG and **the build fails**.
  Use PNG, JPG or WebP.
- Upload **one** good photo; the site makes smaller versions itself (WebP, 480–2000 px wide) and crops
  it to each slot's shape. A small image is never enlarged.

Minimum sizes that work well (width × height):

| Where | Crop | Upload at least |
|---|---|---|
| Hero (large photo) | full width; on mobile portrait 4:5 | 2000 px wide, landscape |
| Cover image (action / ChemExpo), Image before playback (Video) | 16:9 | 1600 × 900 |
| Action card | 3:2 | 1200 × 800 |
| Photo gallery, Text + image | 4:3 | 1200 × 900 |
| Timeline | 3:2 | 960 × 640 |
| Member photo (Team) | square | 480 × 480 |
| Tile photo (Action categories) | square (shown round) | 600 × 600 |
| Logo (Supporters) | 64 px tall on the page | 128 px tall, transparent PNG |
| Icon (Values / icons) | 64 px | square PNG |

- Cropping keeps the "interesting" part (smart crop), but keep the subject near the centre, or use «Focus».
- **«Alt text»:** one sentence on what the photo shows, for people who can't see it. Not needed for
  value icons, category tiles, video images (decorative). Logos use the supporter's name automatically.

---

## 10. Save → check the preview → Publish

1. Make all your changes, then click **Save** once. Don't save after every small edit: each save
   rebuilds the preview site, and builds have a monthly limit.
2. Wait a minute or two.
3. Check **https://preview.chemecon-website.pages.dev** (on a phone too). If it looks old, refresh.
4. Click **Publish** in the sidebar and confirm. The live site updates in a few minutes.

- **Publish puts everyone's saved changes live**, not only yours. If someone else has something
  half-finished, talk to them first. You can't publish just one change.
- **The preview link is public.** Search engines are told to skip it, but anyone with the link can open
  it. Don't save anything that mustn't be seen.
- Saved but not published = only on the preview site. Unsaved drafts stay in that browser.
- If there is nothing new, Publish changes nothing.
- If a change hasn't appeared on the preview site after 5 minutes, **don't publish**; tell the
  maintainer. Collaborators can't see build errors.
- If Publish fails, nothing was published and the live site stays as it was. Tell the maintainer.
- Behind the scenes: each Save is one commit on the `preview` branch; Publish merges `preview` into
  `main`; Cloudflare Pages builds both sites.

## 11. Undoing mistakes

- Pages CMS has **no history or restore button**.
- Small mistake: fix it and **Save** again. If it was already live, **Publish** too.
- Something wrong is live and it's urgent: tell the maintainer, who can put the previous version of the
  site back at once.
- Deleted something, or not sure what changed: tell the maintainer **which page and roughly what
  time**. Every save is a commit, so the maintainer can restore it from the Git history. Nothing is lost.

## 12. Limits and pitfalls (checklist)

- **An empty list item can't be saved** (an empty card, timeline item, question, photo). Delete it
  instead of leaving it empty.
- «Two cards ("What's on now")»: delete the second card to go back to the automatic card.
- **Pasting from Word / Google Docs** keeps bold, lists, links; colours, fonts and sizes are dropped
  (text is stored as Markdown). For tables or messy formatting, paste as plain text (Ctrl+Shift+V) and
  format in the CMS (unconfirmed).
- Pages CMS always strips scripts, iframes, inline styles and forms from text; other unsupported HTML
  is hidden. For videos use the «Video» section, not embed code.
- Action file names and category «Key»: Latin letters, and don't change them afterwards.
- **No SVG uploads**: the build fails.
- Dates: «Event date» decides "upcoming", not «Publish date».
- New page, new team or supporter group, new section type, design changes: ask the maintainer.
- Names and photos of people: only with consent. The repository and save history are public.
