param(
    [Parameter(Mandatory=$true)][string]$GameDir,
    [string]$StreamlineDir = "C:\dev\sdk\streamline-sdk-v2.14.16\bin\x64"
)

$repoDir = $PSScriptRoot
$exePath = Join-Path $GameDir "game_scarlett_master.exe"
if (-not (Test-Path $exePath)) {
    Write-Error "Could not find game_scarlett_master.exe inside: $GameDir"
    exit 1
}

$csCode = @"
using System;
using System.Diagnostics;
using System.IO;

class Program {
    static int Main() {
        string repoDir = @"$repoDir";
        string scriptPath = Path.Combine(repoDir, "scripts", "play-nvidia.ps1");
        string gameDir = @"$GameDir";
        string exePath = @"$exePath";

        var psi = new ProcessStartInfo {
            FileName = "powershell.exe",
            Arguments = "-NoProfile -ExecutionPolicy Bypass -File \"" + scriptPath + "\" -Exe \"" + exePath + "\" -SeriesS -Dlss performance",
            WorkingDirectory = repoDir,
            UseShellExecute = false
        };

        psi.EnvironmentVariables["VICTORY_GAME_DIR"] = gameDir;
        psi.EnvironmentVariables["VICTORY_DATA_DIR"] = gameDir;
        psi.EnvironmentVariables["VICTORY_CACHE_DIR"] = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "victory", "cache-norane-tn");
        psi.EnvironmentVariables["VICTORY_STREAMLINE_DIR"] = @"$StreamlineDir";
        psi.EnvironmentVariables["VICTORY_HOST_WAVE"] = "64";
        psi.EnvironmentVariables["VICTORY_LEVELS_ON_DEMAND"] = "0";
        psi.EnvironmentVariables["VICTORY_TEXTURE_STAGE_MS"] = "64";
        psi.EnvironmentVariables["VICTORY_TEXTURE_CATCHUP"] = "1";

        var proc = Process.Start(psi);
        proc.WaitForExit();
        return proc.ExitCode;
    }
}
"@

$outExe = Join-Path $repoDir "Launch-Norane-Victory-TN.exe"
Add-Type -TypeDefinition $csCode -OutputAssembly $outExe -OutputType ConsoleApplication
Write-Host "Built: $outExe" -ForegroundColor Green
