# Taxer, c'est voler ?

A simulated conversation that weighs the arguments for and against the claim that taxation is theft.
It is the French adaptation, by Viande Tiède, of Tomasz Kaye's [Is Taxation Theft?](http://exploreistaxationtheft.com/).

- Live page: https://www.libertarien.net/TaxerVoler/ (also reached through https://www.taxervoler.xyz)
- Edited in the libertarien.net admin: Gestion › Conversations › « Taxer, c'est voler ? »

## What is where

| Path | What it is |
| --- | --- |
| `site/` | The page as published: `index.html`, `conversation.css`, `conversation.js` (the screens), `flow-engine.js` (the rules), `conversation.json` (the script), images, fonts. Same look as the Diagnostic libéral (Quiz Liberal). |
| Top bar | The one of libertarien.net: `/barre`, from the MDL project (`web/barre.js`, links in `web/menu.json`). Nothing to change here when the menu changes. In a local preview the page keeps its own simple header. |
| `site/conversation.json` | The whole conversation: parts, steps, answers, and which step follows which answer. The format is described at the top of `flow-engine.js`. |
| `tools/test-flow.js` | Plays every possible path through the script and fails on a dead end, an unused answer, an unreachable step or a broken reference. |
| `tools/play-paths.js` | Clicks through paths in the real page (see the file for how). |
| `tools/compare-ink.js` | Lists the sentences of the old Ink script that are not word for word in `conversation.json` (to check the conversion). |
| `deploy.ps1` | Publishes `site/` to libertarien.net, and sets the redirects of the old addresses on churchofzer.com. |
| `redirection-churchofzer/.htaccess` | The redirect left in churchofzer.com/TiT/. |
| `preview.ps1` | Local preview at http://localhost:8765/TaxerVoler/. |
| `TiT/`, `images/`, `*.ink` | The original Ink version (2019–2021), kept for reference. Not published any more. |

## Where the conversation comes from

The page asks the libertarien.net API for the version saved in Gestion (`<meta name="flow-api" content="/api/flows/taxer-voler">`).
If the API does not answer, it plays its own `conversation.json`. So:

- **To change a question, an answer or where an answer leads**, use Gestion › Conversations. « Tester » shows the draft in the real
  page; « Enregistrer » publishes it at once. Every saved version is kept (Historique).
- `site/conversation.json` is the starting copy and the fallback. After big changes in Gestion, download the JSON (onglet JSON) and
  save it here, so that the fallback stays close.

A visitor's progress is the list of answers they chose, kept in their browser. If the script changes under them, they resume at the
last step that still exists.

## Checks

Needs Node.js (any recent version).

```powershell
node tools/test-flow.js
node tools/test-flow.js --examples
node tools/test-flow.js --cover=paths.json
```

The first run must end with exit code 0. `--examples` prints the shortest path to each ending. `--cover` writes paths that,
together, use every answer and reach every ending; `tools/play-paths.js` replays them in the browser.

## Local preview

```powershell
.\preview.ps1
```

Then open http://localhost:8765/TaxerVoler/. With a local MdL API on port 8081, `.\preview.ps1 -Api http://127.0.0.1:8081` makes
the page read the version saved in the local Gestion, as it does online.

## Publishing

```powershell
.\deploy.ps1 -LibertarienUser u123-xxxxxxxx
```

It saves the previous folder to `~/taxervoler-backups`, puts `site/` in `~/www/libertarien.net/public_html/TaxerVoler`, and makes
`/taxervoler/` redirect to it. The first time (once MdL has its Conversations section) it also copies `conversation.json` into
Gestion; later runs never overwrite what was edited there.

After a change to `conversation.css` or `conversation.js`, raise the `?v=` number in `index.html`: SiteGround serves these files
with a long cache.

The redirects of the old addresses (churchofzer.com/TiT/ and taxervoler.xyz) are described in `MIGRATION.md`.
