param(
    [Parameter(Mandatory = $true)]
    [string]$UnrealRoot
)

$ErrorActionPreference = "Stop"
$RepoRoot = Split-Path -Parent $PSScriptRoot
$PluginDescriptor = Join-Path $RepoRoot "DreamAwakeSpatial.uplugin"
$RunUAT = Join-Path $UnrealRoot "Engine\Build\BatchFiles\RunUAT.bat"
$EditorCmd = Join-Path $UnrealRoot "Engine\Binaries\Win64\UnrealEditor-Cmd.exe"
$Artifacts = Join-Path $RepoRoot "Artifacts\UnrealVerification"
$PluginPackage = Join-Path $Artifacts "PluginPackage"
$HostRoot = Join-Path $Artifacts "SmokeHost"
$HostProject = Join-Path $HostRoot "DreamAwakeSmokeHost.uproject"
$ReportPath = Join-Path $Artifacts "AutomationReport"

foreach ($RequiredPath in @($PluginDescriptor, $RunUAT, $EditorCmd)) {
    if (-not (Test-Path $RequiredPath)) {
        throw "Required path does not exist: $RequiredPath"
    }
}

if (Test-Path $Artifacts) {
    $ResolvedArtifacts = (Resolve-Path $Artifacts).Path
    $ResolvedRepo = (Resolve-Path $RepoRoot).Path
    if (-not $ResolvedArtifacts.StartsWith($ResolvedRepo)) {
        throw "Refusing to replace artifacts outside the repository: $ResolvedArtifacts"
    }
    Remove-Item -Recurse -Force $Artifacts
}

New-Item -ItemType Directory -Force $PluginPackage | Out-Null
& $RunUAT BuildPlugin `
    "-Plugin=$PluginDescriptor" `
    "-Package=$PluginPackage" `
    "-TargetPlatforms=Win64" `
    -Rocket
if ($LASTEXITCODE -ne 0) {
    throw "BuildPlugin failed with exit code $LASTEXITCODE"
}

$HostPluginRoot = Join-Path $HostRoot "Plugins\DreamAwakeSpatial"
New-Item -ItemType Directory -Force $HostPluginRoot | Out-Null
Copy-Item -Recurse -Force (Join-Path $PluginPackage "*") $HostPluginRoot

$ProjectDefinition = @{
    FileVersion = 3
    EngineAssociation = "5.8"
    Category = "Tests"
    Description = "Disposable Dream Awake plugin Automation host"
    Plugins = @(
        @{
            Name = "DreamAwakeSpatial"
            Enabled = $true
        }
    )
}
$ProjectDefinition | ConvertTo-Json -Depth 4 | Set-Content -Encoding UTF8 $HostProject

New-Item -ItemType Directory -Force $ReportPath | Out-Null
& $EditorCmd $HostProject `
    -unattended `
    -nop4 `
    -nosplash `
    -NullRHI `
    '-ExecCmds=Automation RunTests DreamAwake; Quit' `
    '-TestExit=Automation Test Queue Empty' `
    "-ReportExportPath=$ReportPath" `
    -log
if ($LASTEXITCODE -ne 0) {
    throw "Unreal Automation failed with exit code $LASTEXITCODE"
}

Write-Host "Dream Awake Unreal verification passed."
Write-Host "Automation report: $ReportPath"
