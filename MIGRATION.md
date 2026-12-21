# Moving « Taxer, c'est voler ? » to libertarien.net

## Before

- https://churchofzer.com/TiT/ served the Ink version (`TiT/` in this folder).
- taxervoler.xyz is a link to churchofzer.com's web folder. Its root redirected to `http://churchofzer.com/TiT` through
  churchofzer.com's root `.htaccess`, in several hops (http → https → http → https).
- The Diagnostic libéral result page links to https://www.taxervoler.xyz, so that address must keep working.

## After

| Old address | Goes to | How |
| --- | --- | --- |
| http(s)://(www.)taxervoler.xyz/anything | https://www.libertarien.net/TaxerVoler/ | 301, one hop: a block right after `RewriteEngine on` in churchofzer.com's root `.htaccess`, before its http → https rule |
| http(s)://churchofzer.com/TiT/anything | https://www.libertarien.net/TaxerVoler/ | 301: `redirection-churchofzer/.htaccess`, alone in the TiT folder |
| https://www.libertarien.net/taxervoler/… | /TaxerVoler/… | 301, made by `deploy.ps1` |

Why the TiT folder is emptied: SiteGround's nginx serves any existing static file (html, js, css, images) itself, without reading
`.htaccess`. A redirect in `TiT/.htaccess` only works for files that are not there any more. The old files are saved first.

## Steps (each one only with the go-ahead of the site's owner)

1. **Quiz page**: `.\deploy.ps1 -LibertarienUser <user>`. Check https://www.libertarien.net/TaxerVoler/ on a phone and a computer.
2. **MdL** (Gestion › Conversations): back up the database, deploy MdL with the `flows` tables, then run the quiz deploy again
   (or `php api/cli/import-flow.php taxer-voler TaxerVoler/conversation.json --url=/TaxerVoler/` in public_html) so that Gestion has
   the conversation. Check that a change saved in Gestion shows on the page.
3. **Redirects**: `.\deploy.ps1 -ChurchUser <user>`. It refuses to run while the new page does not answer.
   Saved first in `~/taxervoler-backups` on churchofzer.com: the TiT folder (`churchofzer-TiT-<date>.tar.gz`) and the root `.htaccess`
   (`churchofzer-root-htaccess-<date>`).
4. **Check** each old address with `curl -sI`: one 301 straight to https://www.libertarien.net/TaxerVoler/.

## Undo

- Redirects: on churchofzer.com, put back the saved root `.htaccess` and unpack the saved TiT archive into `public_html`.
- Quiz page: `~/taxervoler-backups/TaxerVoler-<date>.tar.gz` on libertarien.net holds the folder as it was before each deploy.
- Conversation edited in Gestion: Historique › Charger on any earlier version, then Enregistrer.
