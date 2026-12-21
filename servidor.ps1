# Servidor local simple: sirve formulario.html en http://localhost:8080
$puerto = 8080
$archivo = Join-Path $PSScriptRoot "formulario.html"

$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$puerto/")
$listener.Start()
Write-Host "Servidor en http://localhost:$puerto/  (Ctrl+C para detener)"

try {
    while ($listener.IsListening) {
        $ctx = $listener.GetContext()
        $bytes = [System.IO.File]::ReadAllBytes($archivo)
        $ctx.Response.ContentType = "text/html; charset=utf-8"
        $ctx.Response.ContentLength64 = $bytes.Length
        $ctx.Response.OutputStream.Write($bytes, 0, $bytes.Length)
        $ctx.Response.Close()
    }
} finally {
    $listener.Stop()
}
