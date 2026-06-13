$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$port = 4173
$prefix = "http://localhost:$port/"
$listener = [System.Net.HttpListener]::new()
$listener.Prefixes.Add($prefix)
$listener.Start()
Write-Host "G84 Lights running at $prefix"
Write-Host "Press Ctrl+C to stop."

$contentTypes = @{
  ".html" = "text/html; charset=utf-8"
  ".css" = "text/css; charset=utf-8"
  ".js" = "text/javascript; charset=utf-8"
  ".json" = "application/json; charset=utf-8"
  ".zip" = "application/zip"
}

try {
  while ($listener.IsListening) {
    $context = $listener.GetContext()
    $path = [uri]::UnescapeDataString($context.Request.Url.AbsolutePath.TrimStart("/"))
    if ([string]::IsNullOrWhiteSpace($path)) { $path = "index.html" }
    $path = $path -replace "/", "\"
    $file = Join-Path $root $path
    $resolved = Resolve-Path -LiteralPath $file -ErrorAction SilentlyContinue

    if ($resolved -and $resolved.Path.StartsWith($root, [System.StringComparison]::OrdinalIgnoreCase)) {
      $bytes = [System.IO.File]::ReadAllBytes($resolved.Path)
      $extension = [System.IO.Path]::GetExtension($resolved.Path).ToLowerInvariant()
      $context.Response.StatusCode = 200
      $context.Response.ContentType = $contentTypes[$extension]
      if (-not $context.Response.ContentType) { $context.Response.ContentType = "application/octet-stream" }
      $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    } else {
      $bytes = [System.Text.Encoding]::UTF8.GetBytes("Not found")
      $context.Response.StatusCode = 404
      $context.Response.ContentType = "text/plain; charset=utf-8"
      $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
    }

    $context.Response.Close()
  }
}
finally {
  $listener.Stop()
  $listener.Close()
}
