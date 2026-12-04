$ErrorActionPreference = "Stop"
$root = (Resolve-Path $PSScriptRoot).Path
$listener = New-Object System.Net.HttpListener
$prefix = "http://+:8765/"
$listener.Prefixes.Add($prefix)
try {
    $listener.Start()
    Write-Host "English Bee server is listening on port 8765." -ForegroundColor Green
    Write-Host "On this PC: http://127.0.0.1:8765/" -ForegroundColor Green
    Write-Host "On your phone: use this PC’s local IPv4 address, e.g. http://192.168.x.x:8765/" -ForegroundColor Cyan
    Write-Host "Keep this window open. Press Ctrl+C to stop." -ForegroundColor Yellow
    Start-Process "http://127.0.0.1:8765/"
    while ($listener.IsListening) {
        $context = $listener.GetContext()
        try {
            $relative = [Uri]::UnescapeDataString($context.Request.Url.AbsolutePath.TrimStart('/'))
            if ([string]::IsNullOrWhiteSpace($relative)) { $relative = "index.html" }
            $candidate = [IO.Path]::GetFullPath((Join-Path $root $relative))
            if (-not $candidate.StartsWith($root, [StringComparison]::OrdinalIgnoreCase)) {
                $context.Response.StatusCode = 403
                $bytes = [Text.Encoding]::UTF8.GetBytes("Forbidden")
            } elseif (-not (Test-Path -LiteralPath $candidate -PathType Leaf)) {
                $context.Response.StatusCode = 404
                $bytes = [Text.Encoding]::UTF8.GetBytes("Not found: $relative")
            } else {
                $ext = [IO.Path]::GetExtension($candidate).ToLowerInvariant()
                $mime = switch ($ext) {
                    ".html" { "text/html; charset=utf-8" }
                    ".js" { "application/javascript; charset=utf-8" }
                    ".css" { "text/css; charset=utf-8" }
                    ".json" { "application/json; charset=utf-8" }
                    ".svg" { "image/svg+xml" }
                    ".png" { "image/png" }
                    ".jpg" { "image/jpeg" }
                    ".jpeg" { "image/jpeg" }
                    ".webp" { "image/webp" }
                    ".ico" { "image/x-icon" }
                    ".webmanifest" { "application/manifest+json" }
                    default { "application/octet-stream" }
                }
                $context.Response.ContentType = $mime
                $bytes = [IO.File]::ReadAllBytes($candidate)
                $context.Response.StatusCode = 200
            }
            $context.Response.ContentLength64 = $bytes.Length
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } catch {
            $context.Response.StatusCode = 500
            $bytes = [Text.Encoding]::UTF8.GetBytes("Server error: " + $_.Exception.Message)
            $context.Response.ContentLength64 = $bytes.Length
            $context.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        } finally {
            $context.Response.OutputStream.Close()
        }
    }
} catch {
    Write-Host ("Could not start local server: " + $_.Exception.Message) -ForegroundColor Red
    Write-Host "If port 8765 is busy, close another English Bee server window and try again."
}
