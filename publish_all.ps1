$ErrorActionPreference = "Stop"

$modules = @(
  "xof-engine-spec",
  "xof-engine-runtime",
  "xof-engine-navigation",
  "xof-engine-analytics",
  "xof-engine-data",
  "xof-engine-core",
  "xof-renderer-compose"
)

$root = Get-Location

foreach ($m in $modules) {
  if (-not (Test-Path (Join-Path $root $m))) {
    Write-Host "Missing folder: $m (did you unzip all projects side-by-side?)"
    exit 1
  }
}

foreach ($m in $modules) {
  Write-Host "==> Publishing $m to mavenLocal..."
  Push-Location (Join-Path $root $m)
  ./gradlew publishToMavenLocal
  Pop-Location
}

Write-Host ""
Write-Host "✅ Done. All modules published to mavenLocal()."
Write-Host "Now you can build the demo app (if present):"
Write-Host "  cd xof-demo-app; ./gradlew :composeApp:assembleDebug"
