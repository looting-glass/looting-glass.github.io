# looting-glass.github.io: notes for agents

The website for Looting Glass. `README.md` covers the layout and how to preview it; this file
holds what has to stay true.

## Keep it current with the releases

The site must always show the latest release of both apps: the Changelog sections of
`index.html` and `android.html`, and the download buttons under Install on `index.html`.

- `scripts/build.py` fills both in from the GitHub releases at deploy time, and a daily run
  deploys, so a release reaches the site within a day. To show it right away, start a deploy
  once the release workflow has attached its files:
  `gh workflow run Pages --repo looting-glass/looting-glass.github.io`.
- Then check the live pages (https://looting-glass.github.io/ and `/android.html`): the newest
  version is on top of the changelog and marked Latest, and every download button points at
  that version's file under `releases/download/`, not at the release page.
- A download button that falls back to the release page means the build didn't find the file:
  the deploy log warns "has no *-<suffix>". When a release renames or adds a download (another
  platform or package), update the `data-asset` suffixes and buttons in `index.html` in the
  same change, and the install text around them.

## Git

GitHub Flow with squash-merged PRs and Conventional Commit titles (`feat: …`, `fix: …`,
`ci: …`, `docs: …`), like the app repos. Pushing to `main` deploys. Commit and push when the
maintainer asks.

## What gets deployed

Only what `FILES` in `scripts/build.py` lists ends up in `_site/` and on the site, plus the
generated `docs/` pages. Add any new top-level file there (`robots.txt`, `sitemap.xml`, a
verification file, …) in the same change, then check its live URL after the deploy. `doc.html`
is the docs pages' template, so it isn't listed.

## Docs

The desktop app's documentation lives in its repo's `docs/`, next to the code, and is the only
copy: `scripts/docs.py` renders it at deploy time, in the order `docs/README.md` lists the pages,
and fills in the Documentation section of `index.html` and the docs' `sitemap.xml` entries from
the same list. It renders the docs as of the latest desktop release, so they describe what
players can install: a docs change on the desktop repo's `main` reaches the site with the next
release. Don't write user-guide content into `index.html`; change the page in the desktop repo. After a run, check that `/docs/` lists every page and that the deploy
log has no "warning:" lines about links.

## Not GGG

GGG's [developer guidelines](https://www.pathofexile.com/developer/docs#guidelines) ask fan
tools not to look official. Every page keeps its footer notice that Looting Glass is fan-made
and "not affiliated with or endorsed by Grinding Gear Games", and the site uses no GGG or game
logos, and no ads or paid offers. The app repos' `AGENTS.md` (*GGG's rules*) has the rest.

## Looks

Colours come from the app's KDE look (top of `style.css`); keep to them, with the purple accent
for highlights. Screenshots are the app repos' `docs/screenshots`, fetched at deploy time (the
desktop's from its latest release, like the docs); change them there, not here. A section that
shows a desktop screenshot the latest release doesn't have yet fails the deploy, so it waits for
that release.
