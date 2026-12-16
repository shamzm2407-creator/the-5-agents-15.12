<#
.SYNOPSIS
  Generate an image with OpenAI (model gpt-image-2) and save it as PNG.

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .claude/skills/gpt-image-gen/generate.ps1 -Prompt "a red apple, flat illustration" -Output "yuval/outputs/apple.png"

  Pure PowerShell 5.1+: no jq, base64, bash or Python needed.
  The model is gpt-image-2 on purpose. Do not change it.
#>
param(
    [Parameter(Mandatory = $true)][string]$Prompt,
    [Parameter(Mandatory = $true)][string]$Output,
    [string]$Size = "1024x1024",
    [string]$Quality = "medium"
)

$ErrorActionPreference = "Stop"
$Model = "gpt-image-2"   # Do not replace. Errors come from the key or the parameters, not the model name.

function Fail([string]$msg) {
    [Console]::Error.WriteLine("ERROR: $msg")
    exit 1
}

# --- API key: environment first, then .env in the project root ---
$projectRoot = (Resolve-Path (Join-Path $PSScriptRoot "..\..\..")).Path
$apiKey = $env:OPENAI_API_KEY
if ([string]::IsNullOrWhiteSpace($apiKey)) {
    $envFile = Join-Path $projectRoot ".env"
    if (Test-Path $envFile) {
        foreach ($line in Get-Content $envFile -Encoding UTF8) {
            if ($line -match '^\s*OPENAI_API_KEY\s*=\s*(.*)\s*$') {
                $apiKey = $Matches[1].Trim().Trim('"').Trim("'")
            }
        }
    }
}
if ([string]::IsNullOrWhiteSpace($apiKey)) {
    Fail "OPENAI_API_KEY is empty. Paste your key into $projectRoot\.env (OPENAI_API_KEY=sk-...)."
}

# --- Output path (relative paths resolve against the current directory) ---
if (-not [IO.Path]::IsPathRooted($Output)) {
    $Output = Join-Path (Get-Location).Path $Output
}
$Output = [IO.Path]::GetFullPath($Output)
$outDir = Split-Path -Parent $Output
if (-not (Test-Path $outDir)) { New-Item -ItemType Directory -Force -Path $outDir | Out-Null }

# --- Request ---
$body = [ordered]@{
    model         = $Model
    prompt        = $Prompt
    size          = $Size
    quality       = $Quality
    output_format = "png"
} | ConvertTo-Json -Compress
$bodyBytes = [Text.Encoding]::UTF8.GetBytes($body)

[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

try {
    $resp = Invoke-RestMethod -Method Post `
        -Uri "https://api.openai.com/v1/images/generations" `
        -Headers @{ Authorization = "Bearer $apiKey" } `
        -ContentType "application/json; charset=utf-8" `
        -Body $bodyBytes `
        -TimeoutSec 300
}
catch {
    $detail = $_.Exception.Message
    $r = $_.Exception.Response
    if ($r) {
        try {
            $reader = New-Object IO.StreamReader($r.GetResponseStream())
            $raw = $reader.ReadToEnd()
            try { $detail = "HTTP $([int]$r.StatusCode): " + (($raw | ConvertFrom-Json).error.message) }
            catch { $detail = "HTTP $([int]$r.StatusCode): $raw" }
        } catch { }
    }
    Fail "OpenAI API call failed (model $Model). $detail"
}

$b64 = $null
if ($resp -and $resp.data -and $resp.data.Count -gt 0) { $b64 = $resp.data[0].b64_json }
if ([string]::IsNullOrWhiteSpace($b64)) {
    Fail "No b64_json in the API response: $(($resp | ConvertTo-Json -Depth 4 -Compress))"
}

# --- Decode and save ---
$bytes = [Convert]::FromBase64String($b64)
[IO.File]::WriteAllBytes($Output, $bytes)

# --- Verify ---
if (-not (Test-Path $Output)) { Fail "File was not created: $Output" }
$len = (Get-Item $Output).Length
if ($len -le 0) { Fail "File is empty: $Output" }
$isPng = ($bytes.Length -ge 8 -and $bytes[0] -eq 0x89 -and $bytes[1] -eq 0x50 -and $bytes[2] -eq 0x4E -and $bytes[3] -eq 0x47)
if (-not $isPng) { Fail "File was written but is not a PNG: $Output" }

Write-Output "OK: $Output ($len bytes)"
