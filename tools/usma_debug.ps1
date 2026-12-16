param(
  [switch]$Full,
  [switch]$BuildWeb,
  [string]$ReportPath = ""
)

$ErrorActionPreference = "Continue"
$projectRoot = Split-Path -Parent $PSScriptRoot
$results = [System.Collections.Generic.List[object]]::new()

function Add-Result {
  param([string]$Area, [string]$Status, [string]$Evidence)
  $results.Add([PSCustomObject]@{ Area = $Area; Status = $Status; Evidence = $Evidence })
}

function Check-File {
  param([string]$Area, [string]$RelativePath, [string]$Evidence)
  if (Test-Path (Join-Path $projectRoot $RelativePath)) {
    Add-Result $Area "PASS" $Evidence
  } else {
    Add-Result $Area "FAIL" "Missing $RelativePath"
  }
}

function Invoke-QualityCheck {
  param([string]$Label, [string]$FileName, [string[]]$Arguments)
  $tool = Get-Command $FileName -ErrorAction SilentlyContinue
  if ($null -eq $tool) {
    Add-Result $Label "WARN" "$FileName is not available on PATH"
    return
  }
  Push-Location $projectRoot
  & $tool.Source @Arguments
  $exitCode = $LASTEXITCODE
  Pop-Location
  if ($exitCode -eq 0) {
    Add-Result $Label "PASS" "$FileName $($Arguments -join ' ') completed successfully"
  } else {
    Add-Result $Label "FAIL" "$FileName $($Arguments -join ' ') exited with code $exitCode"
  }
}

Write-Host "USMA PROJECT DEBUG REPORT" -ForegroundColor Cyan
Write-Host "Project: $projectRoot"
Write-Host "Started: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host ""

Check-File "Flutter entry point" "lib/main.dart" "Application entry point exists"
Check-File "Web landing page" "lib/features/public/presentation/landing_screen.dart" "Public website screen exists"
Check-File "Scholarship catalog" "assets/data/schemes.json" "Official scheme catalog asset exists"
Check-File "FAQ assistant" "assets/faq/faq.json" "Offline FAQ asset exists"
Check-File "Eligibility engine" "lib/features/eligibility/domain/eligibility_engine.dart" "Rule evaluation engine exists"
Check-File "Document integrity" "lib/features/documents/domain/upload_service.dart" "Upload validation and SHA-256 service exists"
Check-File "Firebase backend" "firebase.json" "Firebase project configuration exists"
Check-File "Cloud verification" "functions/src/index.ts" "Callable verification functions exist"
Check-File "SQLite layer" "lib/core/database/local_database_io.dart" "SQLite implementation exists"
Check-File "Web database fallback" "lib/core/database/local_database_stub.dart" "Browser-compatible fallback exists"

$pubspec = Get-Content (Join-Path $projectRoot "pubspec.yaml") -Raw
if ($pubspec -match "sqflite:") { Add-Result "SQLite dependency" "PASS" "sqflite is declared in pubspec.yaml" } else { Add-Result "SQLite dependency" "FAIL" "sqflite is not declared" }
if ($pubspec -match "firebase_core:") { Add-Result "Firebase dependency" "PASS" "Firebase Core is declared in pubspec.yaml" } else { Add-Result "Firebase dependency" "FAIL" "Firebase Core is not declared" }

if ($Full) {
  Invoke-QualityCheck "Dart analyzer" "flutter" @("analyze")
  Invoke-QualityCheck "Automated tests" "flutter" @("test")
}

if ($BuildWeb) {
  Invoke-QualityCheck "Flutter web build" "flutter" @("build", "web", "--release")
  Check-File "Compiled web output" "build/web/index.html" "Flutter web output exists after build"
}

Write-Host ""
Write-Host "FEATURE STATUS" -ForegroundColor Yellow
$results | Format-Table -AutoSize

$pass = @($results | Where-Object Status -eq "PASS").Count
$warn = @($results | Where-Object Status -eq "WARN").Count
$fail = @($results | Where-Object Status -eq "FAIL").Count
Write-Host "Summary: PASS=$pass  WARN=$warn  FAIL=$fail"

if ($ReportPath) {
  $reportFile = Join-Path $projectRoot $ReportPath
  $results | Format-Table -AutoSize | Out-File -FilePath $reportFile -Encoding utf8
  Add-Content -Path $reportFile -Value "`nSummary: PASS=$pass WARN=$warn FAIL=$fail"
  Write-Host "Saved report: $reportFile" -ForegroundColor Green
}

if ($fail -gt 0) { exit 1 }
