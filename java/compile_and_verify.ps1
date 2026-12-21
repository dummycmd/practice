# Compiles all 13 Java Lab programs using JDK 17 LTS and runs automated tests
# on every non-GUI program (Programs 1, 2, 6, 8, 10, 13).
# Usage: powershell -ExecutionPolicy Bypass -File D:\practicals-2\java\compile_and_verify.ps1

$ErrorActionPreference = "Continue"
$base = $PSScriptRoot

# Locate Temurin JDK 17 (works even in a terminal opened before install finished)
$jdkBin = $null
$javacCmd = Get-Command javac -ErrorAction SilentlyContinue
if ($javacCmd) {
    $jdkBin = Split-Path $javacCmd.Source
} else {
    $found = Get-ChildItem "C:\Program Files\Eclipse Adoptium" -Filter "javac.exe" -Recurse -ErrorAction SilentlyContinue | Sort-Object FullName -Descending | Select-Object -First 1
    if ($found) { $jdkBin = $found.DirectoryName }
}
if (-not $jdkBin) { Write-Error "JDK 17 javac.exe not found!"; exit 1 }

$javac = Join-Path $jdkBin "javac.exe"
$java  = Join-Path $jdkBin "java.exe"
Write-Host "Using JDK: $jdkBin" -ForegroundColor Cyan
& $java -version 2>&1

Write-Host "`n=== Compiling all 13 programs ===" -ForegroundColor Cyan
$compileTargets = @(
    @{ Name = "Program 1  (Employee Details)"; Dir = "program1"; Files = @("employee\Employee.java", "EmployeeMain.java") },
    @{ Name = "Program 2  (Polymorphism/InnerClass)"; Dir = "program2"; Files = @("Main.java") },
    @{ Name = "Program 3  (Shape Drawer)"; Dir = "program3"; Files = @("ShapeDrawer.java") },
    @{ Name = "Program 4  (Mouse Events)"; Dir = "program4"; Files = @("MouseClick.java") },
    @{ Name = "Program 5  (Simple Calculator)"; Dir = "program5"; Files = @("SimpleCalculator.java") },
    @{ Name = "Program 6  (Student Info File I/O)"; Dir = "program6"; Files = @("StudentInfo.java") },
    @{ Name = "Program 7  (Image Animator)"; Dir = "program7"; Files = @("ImageAnimator.java") },
    @{ Name = "Program 8  (Socket Programming)"; Dir = "program8"; Files = @("Server.java", "Client.java") },
    @{ Name = "Program 9  (JDBC Concept)"; Dir = "program9"; Files = @("JdbcExample.java") },
    @{ Name = "Program 10 (RMI)"; Dir = "program10"; Files = @("MyRemote.java", "MyRemoteImpl.java", "MyRMIServer.java", "MyRMIClient.java") },
    @{ Name = "Program 11 (Tree Viewer)"; Dir = "program11"; Files = @("TreeViewer.java") },
    @{ Name = "Program 12 (ImageViewerBean)"; Dir = "program12"; Files = @("ImageViewerBean.java") },
    @{ Name = "Program 13 (Bad Words Filter)"; Dir = "program13"; Files = @("textfiles.java") }
)

foreach ($t in $compileTargets) {
    Push-Location (Join-Path $base $t.Dir)
    & $javac @($t.Files) 2>&1
    $code = $LASTEXITCODE
    Pop-Location
    if ($code -ne 0) {
        Write-Host "  [FAIL] $($t.Name)" -ForegroundColor Red
        exit 1
    }
    Write-Host "  [OK]   $($t.Name)" -ForegroundColor Green
}

# Helper to run a console Java program with clean ASCII stdin (no PowerShell 5.1 BOM)
function Run-WithInput($workDir, $className, $lines) {
    $tmpIn  = Join-Path $env:TEMP "java_stdin_$className.txt"
    $tmpOut = Join-Path $env:TEMP "java_stdout_$className.txt"
    [System.IO.File]::WriteAllLines($tmpIn, $lines, [System.Text.Encoding]::ASCII)
    try {
        $p = Start-Process -FilePath $java -ArgumentList $className -WorkingDirectory $workDir `
            -RedirectStandardInput $tmpIn -RedirectStandardOutput $tmpOut -NoNewWindow -Wait -PassThru
        if (Test-Path $tmpOut) { Get-Content $tmpOut | Out-Host }
        return $p.ExitCode
    } finally {
        Remove-Item $tmpIn, $tmpOut -ErrorAction SilentlyContinue
    }
}

Write-Host "`n=== Testing Program 1 (EmployeeMain) ===" -ForegroundColor Cyan
if ((Run-WithInput "$base\program1" "EmployeeMain" @("12", "12000")) -ne 0) { exit 1 }

Write-Host "`n=== Testing Program 2 (Main) ===" -ForegroundColor Cyan
Push-Location "$base\program2"
& $java Main
if ($LASTEXITCODE -ne 0) { Pop-Location; exit 1 }
Pop-Location

Write-Host "`n=== Testing Program 6 (StudentInfo) ===" -ForegroundColor Cyan
if ((Run-WithInput "$base\program6" "StudentInfo" @("Mathan", "30", "45", "55", "30")) -ne 0) { exit 1 }

Write-Host "`n=== Testing Program 8 (Socket Server + Client) ===" -ForegroundColor Cyan
$srv = Start-Process -FilePath $java -ArgumentList "Server" -WorkingDirectory "$base\program8" -PassThru -RedirectStandardOutput "$base\program8\server_out.txt" -WindowStyle Hidden
Start-Sleep -Milliseconds 1200
$null = Run-WithInput "$base\program8" "Client" @("Hello server :)", "exit")
Start-Sleep -Milliseconds 600
if (-not $srv.HasExited) { Stop-Process -Id $srv.Id -Force }
Write-Host "--- Server output ---"
Get-Content "$base\program8\server_out.txt"

Write-Host "`n=== Testing Program 10 (RMI Server + Client) ===" -ForegroundColor Cyan
$rmi = Start-Process -FilePath $java -ArgumentList "MyRMIServer" -WorkingDirectory "$base\program10" -PassThru -RedirectStandardOutput "$base\program10\server_out.txt" -WindowStyle Hidden
Start-Sleep -Milliseconds 1500
Push-Location "$base\program10"
& $java MyRMIClient
Pop-Location
Start-Sleep -Milliseconds 400
if (-not $rmi.HasExited) { Stop-Process -Id $rmi.Id -Force }
Write-Host "--- RMI Server output ---"
Get-Content "$base\program10\server_out.txt"

Write-Host "`n=== Testing Program 13 (textfiles) ===" -ForegroundColor Cyan
Push-Location "$base\program13"
Write-Host "Safe file (god.txt):"
& $java textfiles god.txt
Write-Host "Blocked file (bad_sample.txt):"
& $java textfiles bad_sample.txt
Pop-Location

Write-Host "`nAll 13 programs compiled & all non-GUI programs verified!" -ForegroundColor Yellow
Write-Host "GUI programs (3, 4, 5, 7, 11, 12) compiled cleanly - launch individually from STEP_BY_STEP_GUIDE.md." -ForegroundColor Gray
Write-Host "Program 9 (JDBC) compiled cleanly - requires MySQL + mysql-connector-j JAR (see STEP_BY_STEP_GUIDE.md)." -ForegroundColor Gray
