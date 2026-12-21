# Local preview: .\preview.ps1 then open http://localhost:8765/TaxerVoler/ (Ctrl+C to stop).
# Serves site\ under /TaxerVoler/ like the real site; / redirects there. There is no API here, so the page
# plays its own conversation.json (pass -Api to proxy /api/ to a local MDL API, e.g. http://127.0.0.1:8081).
param([string]$Root = (Join-Path $PSScriptRoot 'site'), [int]$Port = 8765, [string]$Folder = 'TaxerVoler', [string]$Api = '')
$types = @{ '.html'='text/html; charset=utf-8'; '.css'='text/css; charset=utf-8'; '.js'='text/javascript; charset=utf-8'; '.json'='application/json; charset=utf-8'; '.svg'='image/svg+xml'; '.jpg'='image/jpeg'; '.woff2'='font/woff2'; '.png'='image/png' }
$prefix = "/$Folder/"
$Root = [IO.Path]::GetFullPath($Root)
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")
$listener.Start()
Write-Host "Serving $Root on http://localhost:$Port$prefix"
while ($listener.IsListening) {
  $ctx = $listener.GetContext()
  $path = [Uri]::UnescapeDataString($ctx.Request.Url.AbsolutePath)
  $res = $ctx.Response
  try {
    if ($path.StartsWith('/api/') -or $path.StartsWith('/uploads/')) {
      # GET only: the page reads its conversation and shows images uploaded from the MDL admin.
      if (-not $Api) { $res.StatusCode = 404; $res.Close(); Write-Host "404 $path (no API)"; continue }
      $type = 'application/json; charset=utf-8'
      try {
        $r = Invoke-WebRequest ($Api.TrimEnd('/') + $ctx.Request.Url.PathAndQuery) -UseBasicParsing
        $code = [int]$r.StatusCode; $bytes = $r.RawContentStream.ToArray(); $type = [string]$r.Headers['Content-Type']
      } catch {
        $code = 502; $msg = 'API unreachable'
        if ($_.Exception.Response) { $code = [int]$_.Exception.Response.StatusCode; $msg = 'Not found' }
        $bytes = [Text.Encoding]::UTF8.GetBytes('{"error":"' + $msg + '"}')
      }
      $res.StatusCode = $code; $res.ContentType = $type; $res.Headers.Add('Cache-Control', 'no-store')
      $res.OutputStream.Write($bytes, 0, $bytes.Length); $res.Close(); continue
    }
    if (-not $path.StartsWith($prefix)) { $res.StatusCode = 302; $res.RedirectLocation = $prefix; $res.Close(); continue }
    $rel = $path.Substring($prefix.Length)
    if ($rel -eq '') { $rel = 'index.html' }
    $file = [IO.Path]::GetFullPath((Join-Path $Root $rel))
    if (-not $file.StartsWith($Root) -or -not (Test-Path $file -PathType Leaf)) { $res.StatusCode = 404; $res.Close(); Write-Host "404 $path"; continue }
    $bytes = [IO.File]::ReadAllBytes($file)
    $ext = [IO.Path]::GetExtension($file).ToLower()
    $res.ContentType = $(if ($types.ContainsKey($ext)) { $types[$ext] } else { 'application/octet-stream' })
    $res.Headers.Add('Cache-Control', 'no-store')
    $res.ContentLength64 = $bytes.Length
    $res.OutputStream.Write($bytes, 0, $bytes.Length)
    $res.Close()
  } catch { try { $res.StatusCode = 500; $res.Close() } catch {} }
}
