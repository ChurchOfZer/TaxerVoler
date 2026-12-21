# Publishes the "Taxer, c'est voler ?" conversation to SiteGround over SSH (same method as the Diagnostic liberal).
#
#   Conversation to libertarien.net  (site\ -> ~/www/libertarien.net/public_html/TaxerVoler,
#   plus a lowercase /taxervoler/ that redirects to /TaxerVoler/; the first time, once MdL has its
#   Conversations section, the script is also copied there so that Gestion can edit it):
#     .\deploy.ps1 -LibertarienUser u123-abcdefgh
#
#   Old addresses redirected to the new one, on churchofzer.com (only once the new page answers):
#     - churchofzer.com/TiT/: its old files are saved to ~/taxervoler-backups and replaced by
#       redirection-churchofzer\.htaccess alone (SiteGround's nginx serves any file left there, index.html included,
#       without reading .htaccess);
#     - taxervoler.xyz (its web folder is a link to churchofzer.com's): a block at the top of churchofzer.com's
#       root .htaccess, before its http -> https rule, so http and https both take a single redirect.
#     .\deploy.ps1 -ChurchUser u456-ijklmnop
#
#   Both in one go:  .\deploy.ps1 -LibertarienUser u123-abcdefgh -ChurchUser u456-ijklmnop
#
# SSH usernames: Site Tools of each site > Devs > SSH Keys Manager > your key > Actions > SSH Credentials.
# The key defaults to ~\.ssh\quizliberal_deploy (no passphrase), already imported on both sites.
# Nothing is deleted for good: everything replaced is saved in ~/taxervoler-backups on its server first.
param(
    [string]$LibertarienUser,
    [string]$ChurchUser,
    [string]$Folder = 'TaxerVoler',
    [string]$Key = (Join-Path $HOME '.ssh\quizliberal_deploy'),
    [int]$Port = 18765
)
$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$newUrl = "https://www.libertarien.net/$Folder/"
$lower = $Folder.ToLower()
if (-not $LibertarienUser -and -not $ChurchUser) { throw 'Give -LibertarienUser, -ChurchUser, or both (see the top of this file).' }
if ($Folder -notmatch '^[A-Za-z0-9_-]+$') { throw 'Folder: letters, digits, - and _ only.' }

$sshOpts = @('-o', 'StrictHostKeyChecking=accept-new', '-o', 'ConnectTimeout=20', '-o', 'BatchMode=yes')
if (Test-Path $Key) { $sshOpts = @('-i', $Key) + $sshOpts } else { Write-Host "Key $Key not found: ssh will use ssh-agent / your default keys." }

function Write-Unix([string]$path, [string]$text) {
    [IO.File]::WriteAllText($path, ($text -replace "`r", ''), (New-Object System.Text.UTF8Encoding($false)))
}

function Invoke-Remote([string]$target, [string[]]$files, [string]$scriptName) {
    Write-Host "Uploading to $target ..."
    & scp @sshOpts -P $Port @files "${target}:"
    if ($LASTEXITCODE) { throw "Upload to $target failed" }
    & ssh @sshOpts -p $Port $target "bash ~/$scriptName"
    if ($LASTEXITCODE) { throw "Publishing on $target failed (exit $LASTEXITCODE)" }
}

function Test-Live {
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
    try {
        $page = Invoke-WebRequest ($newUrl + '?check=' + [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()) -UseBasicParsing
        return ($page.Content -match 'conversation\.js')
    } catch { return $false }
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) ('taxervoler-deploy-' + [guid]::NewGuid())
New-Item -ItemType Directory $tmp | Out-Null
try {
    if ($LibertarienUser) {
        $release = Join-Path $tmp 'taxervoler-release.tar.gz'
        & tar -czf $release -C (Join-Path $root 'site') .
        if ($LASTEXITCODE) { throw 'Packing site\ failed' }
        Write-Unix (Join-Path $tmp 'taxervoler-deploy.sh') @"
set -e
cd ~/www/libertarien.net/public_html
stamp=`$(date +%Y%m%d-%H%M%S)
mkdir -p ~/taxervoler-backups
if [ -d $Folder ]; then tar -czf ~/taxervoler-backups/$Folder-`$stamp.tar.gz $Folder; fi
rm -rf $Folder.new
mkdir $Folder.new
tar -xzf ~/taxervoler-release.tar.gz -C $Folder.new
rm -rf $Folder
mv $Folder.new $Folder
find $Folder -type d -exec chmod 755 {} +
find $Folder -type f -exec chmod 644 {} +
# Lowercase address: /$lower/... -> /$Folder/...
if [ "$lower" != "$Folder" ]; then
  mkdir -p $lower
  printf 'RewriteEngine On\nRewriteRule ^(.*)`$ /$Folder/`$1 [R=301,L]\n' > $lower/.htaccess
  chmod 755 $lower
  chmod 644 $lower/.htaccess
fi
# The first time, copy the conversation into MdL (Gestion > Conversations), which the page then reads.
# Later deploys leave the version edited in Gestion alone (--if-missing).
if [ -f api/cli/import-flow.php ]; then
  php api/cli/import-flow.php taxer-voler $Folder/conversation.json --url=/$Folder/ --if-missing || echo "Warning: the conversation was not added to Gestion > Conversations; the page uses its conversation.json."
fi
rm -f ~/taxervoler-release.tar.gz ~/taxervoler-deploy.sh
echo "Conversation published to ~/www/libertarien.net/public_html/$Folder"
"@
        Invoke-Remote "$LibertarienUser@ssh.libertarien.net" @($release, (Join-Path $tmp 'taxervoler-deploy.sh')) 'taxervoler-deploy.sh'
        if (-not (Test-Live)) { throw "$newUrl does not show the conversation yet (flush the SiteGround cache and retry). No redirect was put in place." }
        Write-Host "$newUrl is online."
    }

    if ($ChurchUser) {
        if (-not $LibertarienUser -and -not (Test-Live)) { throw "$newUrl does not answer: the redirects were NOT put in place." }
        $htaccess = Join-Path $tmp 'taxervoler-redirect.htaccess'
        Write-Unix $htaccess ((Get-Content (Join-Path $root 'redirection-churchofzer\.htaccess') -Raw) -replace '/TaxerVoler/', "/$Folder/")
        Write-Unix (Join-Path $tmp 'taxervoler-redirect.sh') @"
set -e
cd ~/www/churchofzer.com/public_html
stamp=`$(date +%Y%m%d-%H%M%S)
mkdir -p ~/taxervoler-backups

# 1. churchofzer.com/TiT/: keep a copy of the old conversation, then leave only the redirect.
if [ -d TiT ]; then
  tar -czf ~/taxervoler-backups/churchofzer-TiT-`$stamp.tar.gz TiT
  find TiT -mindepth 1 -delete
else
  mkdir TiT
fi
mv ~/taxervoler-redirect.htaccess TiT/.htaccess
chmod 755 TiT
chmod 644 TiT/.htaccess

# 2. taxervoler.xyz: one redirect for http and https, any path, placed before the root http -> https rule.
cp .htaccess ~/taxervoler-backups/churchofzer-root-htaccess-`$stamp
block='# BEGIN taxervoler.xyz: the conversation moved to libertarien.net (one redirect, http or https, any path)
RewriteCond %{HTTP_HOST} ^(www\.)?taxervoler\.xyz`$ [NC]
RewriteCond %{REQUEST_URI} !^/\.well-known/
RewriteRule ^ $newUrl [R=301,L]
# END taxervoler.xyz'
export block
awk '
  /^# BEGIN taxervoler\.xyz/ { skip = 1; next }
  skip && /^# END taxervoler\.xyz/ { skip = 0; next }
  skip { next }
  { print }
  !done && tolower(`$0) ~ /^rewriteengine on/ { print ENVIRON["block"]; done = 1 }
  END { if (!done) exit 3 }
' .htaccess > .htaccess.new
mv .htaccess.new .htaccess
chmod 644 .htaccess
rm -f ~/taxervoler-redirect.sh
echo "churchofzer.com/TiT and taxervoler.xyz now redirect to $newUrl"
"@
        Invoke-Remote "$ChurchUser@ssh.churchofzer.com" @($htaccess, (Join-Path $tmp 'taxervoler-redirect.sh')) 'taxervoler-redirect.sh'
    }
} finally {
    Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
