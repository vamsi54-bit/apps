$ok = 0; $bad = 0
function Check($name, $cmd, $required) {
  if (Get-Command $cmd -ErrorAction SilentlyContinue) {
    $v = (& $cmd --version 2>&1 | Select-Object -First 1)
    Write-Host ("  [OK]   {0,-16} {1}" -f $name, $v); $script:ok++
  } elseif ($required) {
    Write-Host ("  [MISS] {0,-16} REQUIRED" -f $name); $script:bad++
  } else {
    Write-Host ("  [skip] {0,-16} optional" -f $name)
  }
}
Write-Host "SecuLoom environment check"
Check "git" "git" $true
if (Get-Command python -ErrorAction SilentlyContinue) { Check "python" "python" $true } else { Check "python" "py" $true }
Check "node" "node" $true
Check "npm" "npm" $true
Check "docker" "docker" $true
docker compose version *> $null
if ($LASTEXITCODE -eq 0) { Write-Host ("  [OK]   {0,-16} {1}" -f "docker compose", (docker compose version)); $ok++ }
else { Write-Host "  [MISS] docker compose   REQUIRED"; $bad++ }
Check "nmap" "nmap" $false
Check "psql" "psql" $false
Write-Host ""; Write-Host "OK: $ok   Missing required: $bad"