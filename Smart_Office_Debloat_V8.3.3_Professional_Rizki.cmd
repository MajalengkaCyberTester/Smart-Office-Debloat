@echo off
setlocal DisableDelayedExpansion
title SMART OFFICE DEBLOAT V8.3.3 - Dev by Rizki Alam Ramdhani
color 07
cls
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "Write-Host ('='*72) -ForegroundColor DarkCyan; Write-Host '  SMART OFFICE DEBLOAT V8.3.3 // PROFESSIONAL CONSOLE EDITION' -ForegroundColor Green; Write-Host '  Dev by Rizki Alam Ramdhani' -ForegroundColor Cyan; Write-Host '  UNIVERSAL WINDOWS OPTIMIZATION / DUAL RECOVERY' -ForegroundColor White; Write-Host '  Approved applications only. No automatic restart.' -ForegroundColor Gray; Write-Host ('='*72) -ForegroundColor DarkCyan"
fltmc >nul 2>&1
if errorlevel 1 (echo Run as Administrator. & pause & exit /b 1)
set "SOD_SELF=%~f0"
set "SOD_ROOT=%~dp0SmartOfficeDebloat"
set "SOD_RESULT=0"
set "SOD_RUN=%RANDOM%-%RANDOM%-%RANDOM%"
for /f %%T in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"') do set "SOD_RUN=%%T-%SOD_RUN%"
set "SOD_LOG=%SOD_ROOT%\Logs\%SOD_RUN%"
set "SOD_BACKUP=%SOD_ROOT%\Backup\%SOD_RUN%"
set "SOD_REPORT=%SOD_ROOT%\Reports\%SOD_RUN%"
for %%D in ("%SOD_LOG%" "%SOD_BACKUP%" "%SOD_REPORT%") do (
 if not exist "%%~D\" mkdir "%%~D"
 if not exist "%%~D\" (echo [ERROR] Cannot create "%%~D" & pause & exit /b 1)
)
>"%SOD_LOG%\Launcher.log" echo Started %date% %time%
if errorlevel 1 (echo [ERROR] Cannot write log & pause & exit /b 1)
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "foreach($k in @('BACKUP','LOG','REPORT')){Write-Host ($k.PadRight(8)+': ') -ForegroundColor Cyan -NoNewline; Write-Host ([Environment]::GetEnvironmentVariable('SOD_'+$k)) -ForegroundColor White}"
set "SOD_RESTORE_FILE=%~dp0Smart_Office_Debloat_Restore_V8.3.3_%SOD_RUN%.cmd"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$ErrorActionPreference='Stop'; try { $l=[IO.File]::ReadAllLines($env:SOD_SELF); $i=[Array]::IndexOf($l,':SOD_EMBEDDED_RESTORE'); if($i -lt 0){throw 'Restore marker missing'}; $r=$l[($i+1)..($l.Length-1)]; [IO.File]::WriteAllLines($env:SOD_RESTORE_FILE,$r,[Text.Encoding]::ASCII); Write-Host ('[OK] Restore CMD: '+$env:SOD_RESTORE_FILE) -ForegroundColor Green; exit 0 } catch { Write-Host $_ -ForegroundColor Red; $_ | Out-String | Add-Content -LiteralPath (Join-Path $env:SOD_LOG 'Launcher.log'); exit 1 }"
if errorlevel 1 (echo [ERROR] Restore CMD generation failed & pause & exit /b 1)
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$ErrorActionPreference='Stop'; try { $lines=[IO.File]::ReadAllLines($env:SOD_SELF); $i=[Array]::IndexOf($lines,':SOD_POWERSHELL'); if($i -lt 0){throw 'Source marker missing'}; $j=[Array]::IndexOf($lines,':SOD_EMBEDDED_RESTORE'); if($j -le $i){throw 'Restore marker missing'}; $code=$lines[($i+1)..($j-1)] -join [Environment]::NewLine; $engine=[scriptblock]::Create($code); & $engine -Apply -Optimize -CleanTemp -OfficeExtras; exit ([int]$env:SOD_RESULT) } catch { Write-Host $_ -ForegroundColor Red; $_ | Out-String | Add-Content -LiteralPath (Join-Path $env:SOD_LOG 'Launcher.log'); exit 1 }"
set "RC=%errorlevel%"
if "%RC%"=="1" goto :SOD_DONE
 echo [BENCHMARK] Waiting 30 seconds after main engine exit...
 timeout /t 30 /nobreak >nul
 "%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$ErrorActionPreference='Stop'; $l=[IO.File]::ReadAllLines($env:SOD_SELF); $a=[Array]::IndexOf($l,':SOD_BENCHMARK'); $b=[Array]::IndexOf($l,':SOD_POWERSHELL'); if($a -lt 0 -or $b -le $a){throw 'Benchmark marker missing'}; & ([scriptblock]::Create(($l[($a+1)..($b-1)] -join [Environment]::NewLine)))"
if errorlevel 1 (echo [ERROR] Benchmark failed & if not "%RC%"=="2" set "RC=2")
:SOD_DONE
echo ========================================================================
set "SOD_EXIT_CODE=%RC%"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command "$c=[int]$env:SOD_EXIT_CODE; switch($c){0{Write-Host '[COMPLETE] All reported operations completed.' -ForegroundColor Green} 1{Write-Host '[ABORTED] Required check or engine failed.' -ForegroundColor Red} 2{Write-Host '[WARNING] One or more operations failed.' -ForegroundColor Red} 3{Write-Host '[COMPLETE] Manual action or restart required.' -ForegroundColor Yellow} default{Write-Host '[UNKNOWN] Unexpected exit code.' -ForegroundColor Yellow}}; Write-Host ('[ENGINE EXIT] Code: '+$c) -ForegroundColor Cyan"
>>"%SOD_LOG%\Launcher.log" echo Engine exit: %RC% - %date% %time%
echo Output: "%SOD_ROOT%"
pause
exit /b %RC%
:SOD_BENCHMARK
$ErrorActionPreference='Stop'; $o=Get-CimInstance Win32_OperatingSystem; $m=[pscustomobject]@{Time=Get-Date;TotalGB=[math]::Round($o.TotalVisibleMemorySize/1MB,2);FreeGB=[math]::Round($o.FreePhysicalMemory/1MB,2);UsagePercent=[math]::Round(100*(1-$o.FreePhysicalMemory/$o.TotalVisibleMemorySize),2)};  $m | Export-Csv (Join-Path $env:SOD_REPORT 'MemoryAfterEngineExit.csv') -NoTypeInformation; Write-Host (' RAM AFTER ENGINE: {0:N2}% | Available {1:N2} / {2:N2} GB' -f $m.UsagePercent,$m.FreeGB,$m.TotalGB) -ForegroundColor $(if($m.UsagePercent -ge 85){'Red'}elseif($m.UsagePercent -ge 70){'Yellow'}else{'Green'}); $h=Join-Path $env:SOD_REPORT 'Final_Report.html'; if(Test-Path -LiteralPath $h){$body=Get-Content -LiteralPath $h -Raw; $fragment=($m | ConvertTo-Html -Fragment) -join [Environment]::NewLine; $body=$body.Replace('</body>','<h2>Post-engine memory</h2>'+$fragment+'</body>'); Set-Content -LiteralPath $h -Value $body -Encoding UTF8}
:SOD_POWERSHELL
param([switch]$Apply,[switch]$OfficeExtras,[switch]$Optimize,[switch]$OptimizeOnly,[switch]$CleanTemp,[switch]$BackgroundOnly,[switch]$StartupOnly,[switch]$Benchmark,[switch]$Optional)
$ErrorActionPreference='Stop'
$ProgressPreference='SilentlyContinue'
$script:stage=0
$script:stageClock=$null
function Get-SODHash([string]$LiteralPath){
 $sha=[Security.Cryptography.SHA256]::Create(); $stream=$null
 try {$stream=[IO.File]::OpenRead($LiteralPath); [pscustomobject]@{Hash=([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-','')}} finally {if($stream){$stream.Dispose()};$sha.Dispose()}
}
$script:failures=0; $script:manual=0; $script:removed=0; $script:restart=$false; $script:events=@()
if($OptimizeOnly){$Optimize=$true}
if($Optimize -and -not $Apply -and -not $OptimizeOnly){throw 'Use -OptimizeOnly for optimization without uninstall'}
if($OptimizeOnly -and $Apply){throw 'Choose -OptimizeOnly or -Apply, not both'}
if(-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)){throw 'Run as Administrator'}
$dir=$env:SOD_REPORT
$backupDir=$env:SOD_BACKUP
$logDir=$env:SOD_LOG
foreach($folder in @($dir,$backupDir,$logDir)){
 New-Item -ItemType Directory -Path $folder -Force | Out-Null
 $probe=Join-Path $folder '.write-test'
 Set-Content -LiteralPath $probe -Value 'OK' -ErrorAction Stop
 Remove-Item -LiteralPath $probe -ErrorAction Stop
}
Start-Transcript -Path (Join-Path $logDir 'Console.log') | Out-Null
$osInfo=Get-CimInstance Win32_OperatingSystem
$osVersion=[version]$osInfo.Version
if($osInfo.ProductType -ne 1 -or ($osVersion.Major -ne 10 -and -not ($osVersion.Major -eq 6 -and $osVersion.Minor -in @(2,3)))){throw 'Unsupported Windows client version'}
if($PSVersionTable.PSVersion.Major -lt 3){throw 'Windows PowerShell 3.0 or later required'}
$modern=$osVersion.Major -eq 10
$compression=$false
if($modern -and (Get-Command Get-MMAgent -ErrorAction SilentlyContinue) -and (Get-Command Enable-MMAgent -ErrorAction SilentlyContinue) -and (Get-Command Disable-MMAgent -ErrorAction SilentlyContinue)){$compression=((Get-Command Enable-MMAgent).Parameters.ContainsKey('MemoryCompression') -and (Get-Command Disable-MMAgent).Parameters.ContainsKey('MemoryCompression'))}
$appxAll=$false
if(Get-Command Remove-AppxPackage -ErrorAction SilentlyContinue){$appxAll=(Get-Command Remove-AppxPackage).Parameters.ContainsKey('AllUsers')}
Write-Host ('Compatibility: '+$osInfo.Caption+' | PowerShell '+$PSVersionTable.PSVersion+' | MemoryCompression='+$compression+' | AppxAllUsers='+$appxAll)
[pscustomobject]@{OS=$osInfo.Caption;Version=$osInfo.Version;PowerShell=[string]$PSVersionTable.PSVersion;MemoryCompression=$compression;AppxAllUsers=$appxAll} | Export-Csv "$dir\Compatibility.csv" -NoTypeInformation

$base=@('4DF9E0F8.Netflix','Facebook.InstagramBeta','Clipchamp.Clipchamp','26720RandomSaladGamesLLC.SimpleSolitaire','Microsoft.MicrosoftSolitaireCollection','Microsoft.GamingApp','Microsoft.XboxApp','Microsoft.Xbox.TCUI','Microsoft.XboxGameOverlay','Microsoft.XboxGamingOverlay','Microsoft.XboxIdentityProvider','Microsoft.XboxSpeechToTextOverlay','Microsoft.Edge.GameAssist','WildTangentGames.63435CFB65F55','Microsoft.Copilot','Microsoft.BingNews','Microsoft.BingWeather','Microsoft.WindowsFeedbackHub','AD2F1837.HPJumpStarts','AD2F1837.HPInc.EnergyStar','C27EB4BA.DropboxOEM','7EE7776C.LinkedInforWindows','PricelinePartnerNetwork.Booking.comAPACBigsavingso','Microsoft.Microsoft3DViewer','Microsoft.Print3D','Microsoft.MixedReality.Portal','MicrosoftCorporationII.MicrosoftFamily','Microsoft.MicrosoftPCManager','Microsoft.Getstarted','Microsoft.Windows.DevHome','Microsoft.WindowsMaps','Microsoft.549981C3F5F10')
# Additional explicitly approved packages (exact names only).
$base+=@('Microsoft.Wallet','Microsoft.Messaging','Microsoft.People','Microsoft.GetHelp','Microsoft.OneConnect','Microsoft.ZuneVideo','Microsoft.ZuneMusic','Microsoft.GamingServices')
$extra=@('MicrosoftTeams','MSTeams','Microsoft.SkypeApp','Microsoft.YourPhone','NearbyShare')
$desktop=@('Windows PC Health Check')
if($OfficeExtras){$base+=$extra;$desktop+=@('Microsoft OneDrive','Quick Share','Microsoft Teams Meeting Add-in for Microsoft Office')}
$optionalApps=@('Microsoft.Todos','Microsoft.PowerAutomateDesktop','Microsoft.OutlookForWindows','microsoft.windowscommunicationsapps','Microsoft.WindowsSoundRecorder','Microsoft.WindowsCamera','0E3921EB.sMedioTrueDVDforHP')
if($Optional){$base+=$optionalApps}
$protect='WindowsTerminal|ScreenSketch|StickyNotes|StorePurchaseApp|ApplicationCompatibility|Update Health Tools|HardwareDiagnostics|Hardware Diagnostics|VideoExtension|ImageExtension|WebMediaExtensions|Chrome|Firefox|Mozilla|Foxit|Nitro|Acrobat|Adobe|Sumatra|WinRAR|7-Zip|WinZip|VNC|AnyDesk|TeamViewer|RustDesk|Office|Microsoft 365|WPS|LibreOffice|Edge|WebView|Printer|PrintExtension|Epson|Canon|Brother|Zebra|Seagull|TeraPrint|WinBox|PuTTY|FileZilla|WinSCP|MySQL|MariaDB|PostgreSQL|SQL Server|ODBC|SIMRS|BPJS|E-Klaim|Defender|Security|Visual C\+\+|\.NET|Java|Runtime|Driver|Intel|Realtek|NVIDIA|AMD|Opera|Brave|WindowsStore|DesktopAppInstaller|Notepad|Calculator|Photos|Paint|HPPrinter|HPSystemEvent'
$roots=@('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\*')
function Desktop {Get-ItemProperty $roots -ErrorAction SilentlyContinue | Where-Object DisplayName}
function Memory {$o=Get-CimInstance Win32_OperatingSystem;[pscustomobject]@{TotalGB=[math]::Round($o.TotalVisibleMemorySize/1MB,2);FreeGB=[math]::Round($o.FreePhysicalMemory/1MB,2);UsagePercent=[math]::Round(100*(1-$o.FreePhysicalMemory/$o.TotalVisibleMemorySize),2)}}
function CategoryColor($category){
 switch($category){'SYSTEM'{'Cyan'} 'PROTECTED'{'Green'} 'ENGINE'{'Magenta'} 'OPTIONAL'{'DarkYellow'} 'REVIEW'{'Yellow'} 'BLOATWARE'{'Red'} 'UNKNOWN'{'Gray'} default{'White'}}
}
function Status($s,$n){$script:events+= [pscustomobject]@{Time=(Get-Date);Status=$s;Detail=$n};switch($s){'FAILED'{$script:failures++} 'MANUAL'{$script:manual++} 'REMOVED'{$script:removed++}};$c=switch($s){'REMOVED'{'Green'} 'FAILED'{'Red'} 'OK'{'Green'} 'MANUAL'{'Yellow'} 'SKIP'{'DarkGray'} default{CategoryColor $s}};Write-Host ('[{0}] ' -f (Get-Date -Format HH:mm:ss)) -ForegroundColor DarkGray -NoNewline; Write-Host ('[{0,-9}] ' -f $s) -ForegroundColor $c -NoNewline; Write-Host $n -ForegroundColor White}
function ConsoleWidth {
 try {return [math]::Max(20,[math]::Min(100,$Host.UI.RawUI.WindowSize.Width-1))}catch{return 72}
}
function Section($label){
 if($script:stageClock){Write-Host (' Previous stage: {0:N1}s' -f $script:stageClock.Elapsed.TotalSeconds) -ForegroundColor DarkGray}
 $script:stage++; $script:stageClock=[Diagnostics.Stopwatch]::StartNew()
 $w=ConsoleWidth
 Write-Host ('='*$w) -ForegroundColor DarkCyan
 Write-Host (' [{0:00}] {1}' -f $script:stage,$label) -ForegroundColor Cyan
 Write-Host ('-'*$w) -ForegroundColor DarkCyan
}
function ShowFields($item){
 foreach($prop in $item.PSObject.Properties){
  Write-Host (' {0,-22}: ' -f $prop.Name) -ForegroundColor Gray -NoNewline
  Write-Host ([string]$prop.Value) -ForegroundColor White
 }
}
function ShowRows($items,$columns){
 $items=@($items | Where-Object {$_ -ne $null}); if($items.Count -eq 0){Write-Host ' (none)' -ForegroundColor Gray;return}
 $w=ConsoleWidth
 $widths=@(foreach($column in $columns){if($column -eq 'Name'){[math]::Max(12,$w-($columns.Count-1)*17-2)}else{[math]::Max(12,$column.Length)}})
 $header=@(for($i=0;$i -lt $columns.Count;$i++){([string]$columns[$i]).PadRight($widths[$i])})
 Write-Host (' '+($header -join ' ')) -ForegroundColor Cyan
 foreach($item in $items){
  $parts=@(for($i=0;$i -lt $columns.Count;$i++){ $column=$columns[$i];$v=[string]$item.$column; if($v.Length -gt $widths[$i]){$v=$v.Substring(0,$widths[$i]-3)+'...'};$v.PadRight($widths[$i]) })
  Write-Host ' ' -NoNewline
  for($i=0;$i -lt $columns.Count;$i++){
   $column=$columns[$i]; $color='White'
   if($column -in @('Category','Status')){$color=CategoryColor $item.$column}
   elseif($column -eq 'IDProcess'){$color='Gray'}
   elseif($column -eq 'Kind'){$color='Cyan'}
   elseif($column -eq 'PrivateRAM_MB'){$color='Magenta'}
   elseif($column -eq 'CPU_Percent'){$color=if([double]$item.$column -ge 50){'Red'}elseif([double]$item.$column -ge 10){'Yellow'}else{'Green'}}
   Write-Host ($parts[$i]+' ') -ForegroundColor $color -NoNewline
  }
  Write-Host '' 
 }
}
function ShowMemory($m){
 $width=[math]::Max(10,[math]::Min(40,(ConsoleWidth)-35))
 $filled=[int][math]::Floor($m.UsagePercent*$width/100);$filled=[math]::Max(0,[math]::Min($width,$filled))
 $color=if($m.UsagePercent -ge 85){'Red'}elseif($m.UsagePercent -ge 70){'Yellow'}else{'Green'}
 Write-Host (' RAM [' ) -NoNewline -ForegroundColor Gray
 Write-Host ('#'*$filled) -NoNewline -ForegroundColor $color
 Write-Host ('.'*($width-$filled)) -NoNewline -ForegroundColor DarkGray
 Write-Host ('] {0:N2}%' -f $m.UsagePercent) -ForegroundColor $color
 Write-Host (' Available: {0:N2} GB / {1:N2} GB' -f $m.FreeGB,$m.TotalGB) -ForegroundColor Gray
}
function ShowClassification($plan){
 $groups=@($plan | Group-Object Status);$max=[math]::Max(1,($groups | Measure-Object Count -Maximum).Maximum)
 foreach($g in $groups | Sort-Object Count -Descending){
  $n=[int][math]::Round(20*$g.Count/$max);if($g.Count -gt 0){$n=[math]::Max(1,$n)};$color=CategoryColor $g.Name
  Write-Host (' {0,-12} [{1}{2}] {3,4}' -f $g.Name,('#'*$n),('.'*(20-$n)),$g.Count) -ForegroundColor $color
 }
}
$browserPattern='^(Microsoft Edge|Opera(?: GX)?(?: Stable)?(?: [0-9][0-9.]*)?|Brave(?: Browser)?|Vivaldi|Safari|Chromium|UC Browser|Yandex(?: Browser)?|Maxthon(?: Browser)?|Tor Browser|Avast Secure Browser|AVG Secure Browser|Waterfox|Pale Moon|LibreWolf|DuckDuckGo(?: Browser)?|Microsoft Edge (Beta|Dev|Canary))$'
$base+=@('Microsoft.MicrosoftEdge.Stable','Microsoft.MicrosoftEdge.Beta','Microsoft.MicrosoftEdge.Dev','Microsoft.MicrosoftEdge.Canary')
function Classify($n,$kind,$system){if($system -or $n -match '^Update for Windows .*\(KB\d+\)$'){return 'SYSTEM'};if($kind -eq 'Desktop' -and ($desktop -contains $n -or $n -match $browserPattern)){return 'BLOATWARE'};if($kind -ne 'Desktop' -and $base -contains $n){return 'BLOATWARE'};if($n -match $protect){return 'PROTECTED'};if($optionalApps -contains $n){return 'OPTIONAL'};if($n -match 'Client\.WebExperience|BingSearch|CrossDevice'){return 'REVIEW'};return 'UNKNOWN'}
function ProcessReport($tag){
 $meta=@{}; Get-CimInstance Win32_Process | ForEach-Object {$meta[[int]$_.ProcessId]=$_}
 $rows=@(Get-CimInstance Win32_PerfFormattedData_PerfProc_Process | Where-Object {$_.IDProcess -gt 0} | Sort-Object WorkingSetPrivate -Descending | ForEach-Object {$m=$meta[[int]$_.IDProcess];[pscustomobject]@{Name=$_.Name;IDProcess=$_.IDProcess;ParentPID=$m.ParentProcessId;Path=$m.ExecutablePath;PrivateRAM_MB=[math]::Round($_.WorkingSetPrivate/1MB,2);PrivateCommit_MB=[math]::Round($_.PrivateBytes/1MB,2);CPU_Raw=$_.PercentProcessorTime;CPU_Percent=[math]::Round([math]::Min(100,$_.PercentProcessorTime/[math]::Max(1,[Environment]::ProcessorCount)),2);Category=if($_.IDProcess -eq $PID){'ENGINE'}elseif($_.Name -match '^(Memory Compression|explorer|dwm|svchost|WmiPrvSE|StartMenuExperienceHost|SearchHost|SearchIndexer|SrTasks|TiWorker|MoUsoCoreWorker|TrustedInstaller|Registry|sppsvc|conhost|ShellExperienceHost)(#\d+)?$'){'SYSTEM'}elseif($_.Name -match '^(MsMpEng|NisSrv|SecurityHealthService)(#\d+)?$' -or $_.Name -match $protect){'PROTECTED'}else{'REVIEW'}}})
 $rows | Export-Csv "$dir\Processes_$tag.csv" -NoTypeInformation
 $rows | Sort-Object CPU_Raw -Descending | Select-Object -First 20 | Export-Csv "$dir\TopCPU_$tag.csv" -NoTypeInformation
 Write-Host ' TOP CPU (%)' -ForegroundColor Cyan
 ShowRows @($rows | Sort-Object CPU_Raw -Descending | Select-Object -First 5) @('Name','CPU_Percent','PrivateRAM_MB')
 Write-Host ' TOP PRIVATE RAM (MB)' -ForegroundColor Cyan
 ShowRows @($rows | Select-Object -First 20) @('Name','IDProcess','PrivateRAM_MB','Category')
 $rows | Group-Object {if($_.Path){$_.Path}else{$_.Name -replace '#[0-9]+$',''}} | ForEach-Object {[pscustomobject]@{Application=$_.Name;Count=$_.Count;PrivateRAM_MB=[math]::Round(($_.Group | Measure-Object PrivateRAM_MB -Sum).Sum,2)}} | Sort-Object PrivateRAM_MB -Descending | Export-Csv "$dir\Grouped_$tag.csv" -NoTypeInformation
 Get-CimInstance Win32_StartupCommand | Select-Object Name,Command,User,Location | Export-Csv "$dir\Startup_$tag.csv" -NoTypeInformation
 Get-ScheduledTask -ErrorAction SilentlyContinue | Select-Object TaskName,TaskPath,State | Export-Csv "$dir\Tasks_$tag.csv" -NoTypeInformation

}
function OptimizeOffice {
 Section 'MEMORY AND BACKGROUND OPTIMIZATION'
 if(-not $BackgroundOnly -and -not $StartupOnly){
 if($compression){try {Get-MMAgent | Export-Clixml "$backupDir\MMAgentBefore.xml"; if((Get-MMAgent).MemoryCompression){Status 'SKIP' 'Memory compression already enabled'}else{Enable-MMAgent -MemoryCompression;if(-not (Get-MMAgent).MemoryCompression){throw 'Memory compression verification failed'};Status 'OK' 'Memory compression enabled'}} catch {Status 'FAILED' $_.Exception.Message}}else{Status 'SKIP' 'Memory compression not supported on this Windows version'}
 try {$cs=Get-CimInstance Win32_ComputerSystem; $cs | Select-Object AutomaticManagedPagefile | Export-Clixml "$backupDir\PagefileBefore.xml"; Get-CimInstance Win32_PageFileSetting | Export-Clixml "$backupDir\PagefileSettingsBefore.xml"; if($cs.AutomaticManagedPagefile){Status 'SKIP' 'Automatic pagefile already enabled'}else{Set-CimInstance -InputObject $cs -Property @{AutomaticManagedPagefile=$true};if(-not (Get-CimInstance Win32_ComputerSystem).AutomaticManagedPagefile){throw 'Pagefile verification failed'};Status 'OK' 'Automatic pagefile configured; restart may be needed'}} catch {Status 'FAILED' $_.Exception.Message}
 $policies=@(@{Key='HKLM\SOFTWARE\Policies\Microsoft\Edge';Values=@('StartupBoostEnabled','BackgroundModeEnabled')},@{Key='HKLM\SOFTWARE\Policies\Microsoft\Dsh';Values=@('AllowNewsAndInterests')})
 foreach($policy in $policies){
  if(-not $modern){Status 'SKIP' 'Modern Edge/Widgets policies skipped on legacy Windows';continue}
  $key=$policy.Key; $pskey='Registry::'+$key.Replace('HKLM','HKEY_LOCAL_MACHINE'); $backup=Join-Path $backupDir (($key.Split('\')[-1])+'.reg')
  try {if(Test-Path $pskey){& reg.exe export $key $backup /y | Out-Null; if($LASTEXITCODE -ne 0){throw 'Registry backup failed'}}; foreach($v in $policy.Values){$old=Get-ItemProperty -Path $pskey -Name $v -ErrorAction SilentlyContinue; [pscustomobject]@{Key=$key;Name=$v;Existed=($null -ne $old);OldValue=if($old){$old.$v}else{$null}} | Export-Csv "$backupDir\PolicyBefore.csv" -Append -NoTypeInformation; if($null -ne $old -and $old.$v -eq 0 -and (Get-Item $pskey).GetValueKind($v) -eq 'DWord'){Status 'SKIP' "Already optimized: $key : $v";continue}; if(-not (Test-Path $pskey)){New-Item -Path $pskey -Force | Out-Null}; New-ItemProperty -Path $pskey -Name $v -Value 0 -PropertyType DWord -Force | Out-Null; Status 'OK' "$key : $v = 0"}}catch{Status 'FAILED' $_.Exception.Message}
 }
 }
 if($modern -and $appxAll -and -not $StartupOnly -and -not $OptimizeOnly){
 # Only stop processes whose executable belongs to an explicitly selected Appx package.
 $packages=@(Get-AppxPackage -AllUsers | Where-Object {$base -contains $_.Name -and -not $_.NonRemovable -and $_.InstallLocation})
 foreach($proc in Get-Process){try{$path=$proc.Path}catch{continue};if(-not $path){continue};try{foreach($pkg in $packages){if($path.StartsWith($pkg.InstallLocation.TrimEnd('\')+'\',[StringComparison]::OrdinalIgnoreCase)){Stop-Process -Id $proc.Id -ErrorAction Stop;Status 'OK' ('Stopped '+$proc.ProcessName);break}}}catch{Status 'FAILED' ($proc.ProcessName+' '+$_.Exception.Message)}}
 }
 if(-not $BackgroundOnly -and -not $OptimizeOnly){
 # Disable only exact known startup entries, after backup. No service or task changes.
 $names=@('MicrosoftPCManager','MSPCManager');if($OfficeExtras){$names+=@('OneDrive','Nearby Share')}
 $keys=@('HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run','HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Run')
 $keys+=@(Get-ChildItem Registry::HKEY_USERS | Where-Object {$_.PSChildName -match '^S-1-5-21-[0-9-]+$'} | ForEach-Object {'HKU\'+$_.PSChildName+'\Software\Microsoft\Windows\CurrentVersion\Run'})
 foreach($key in $keys){$pskey='Registry::'+($key -replace '^HKLM','HKEY_LOCAL_MACHINE' -replace '^HKU','HKEY_USERS');if(-not(Test-Path $pskey)){continue};try{$backup=Join-Path $backupDir (($key -replace '[^a-zA-Z0-9-]','_')+'.reg');& reg.exe export $key $backup /y | Out-Null;if($LASTEXITCODE -ne 0){throw 'Startup backup failed'};foreach($n in $names){$item=Get-ItemProperty -Path $pskey -Name $n -ErrorAction SilentlyContinue;if($null -ne $item){Remove-ItemProperty -Path $pskey -Name $n -ErrorAction Stop;Status 'OK' ('Startup disabled: '+$n)}}}catch{Status 'FAILED' $_.Exception.Message}}
 }
}
function ControlWindowsUpdate {
 Section 'WINDOWS UPDATE CONTROL // POLICY ONLY'
 $key='HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
 try {
  $exists=Test-Path $key
  $old=if($exists){Get-Item $key}else{$null}
  $restore=@('@echo off','fltmc >nul 2>&1','if errorlevel 1 exit /b 1')
  $native='HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'
  if($exists){& reg.exe export $native "$backupDir\WindowsUpdateBefore.reg" /y | Out-Null;if($LASTEXITCODE -ne 0){throw 'Windows Update backup failed'}}
  foreach($name in @('NoAutoUpdate','NoAutoRebootWithLoggedOnUsers')){
   if($old -and $old.GetValueNames() -contains $name){
    if($old.GetValueKind($name) -ne 'DWord'){throw "Unexpected policy type: $name; no changes applied"}
    $restore+=('reg add "'+$native+'" /v '+$name+' /t REG_DWORD /d '+$old.GetValue($name)+' /f')
   }else{$restore+=('reg delete "'+$native+'" /v '+$name+' /f')}
  }
  $restore | Set-Content "$backupDir\RestoreWindowsUpdate.cmd" -Encoding ASCII
  if(-not $exists){New-Item -Path $key -Force | Out-Null}
  foreach($name in @('NoAutoUpdate','NoAutoRebootWithLoggedOnUsers')){
   $item=Get-ItemProperty -Path $key -Name $name -ErrorAction SilentlyContinue
   if($item -and $item.$name -eq 1 -and (Get-Item $key).GetValueKind($name) -eq 'DWord'){Status 'SKIP' "Already configured: $name";continue}
   New-ItemProperty -Path $key -Name $name -PropertyType DWord -Value 1 -Force | Out-Null
   if((Get-ItemProperty -Path $key -Name $name).$name -ne 1){throw "Policy verification failed: $name"}
   Status 'OK' "Policy configured: $name = 1"
  }
  Write-Host 'Policy values verified; actual update behavior is not verified. Windows Home may ignore policies.' -ForegroundColor Yellow
  Write-Host "Restore: $backupDir\RestoreWindowsUpdate.cmd"
 }catch{Status 'FAILED' ('Windows Update policy: '+$_.Exception.Message)}
}
function HealthReport($tag){
 Section "SYSTEM HEALTH // $tag"
 try {Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' | Select-Object DeviceID,@{n='SizeGB';e={[math]::Round($_.Size/1GB,2)}},@{n='FreeGB';e={[math]::Round($_.FreeSpace/1GB,2)}} | Export-Csv "$dir\Disk_$tag.csv" -NoTypeInformation}catch{Status 'SKIP' "Disk report: $_"}
 if($tag -ne 'Before'){if(Test-Path -LiteralPath "$dir\Disk_$tag.csv"){ShowRows @(Import-Csv -LiteralPath "$dir\Disk_$tag.csv") @('DeviceID','SizeGB','FreeGB')};return}
 try {Get-PhysicalDisk | Select-Object FriendlyName,MediaType,HealthStatus,OperationalStatus,Size | Export-Csv "$dir\StorageHealth.csv" -NoTypeInformation}catch{Status 'SKIP' "Storage health unavailable: $_"}
 try {Get-CimInstance Win32_PhysicalMemory | Select-Object Manufacturer,Capacity,Speed,ConfiguredClockSpeed,DeviceLocator | Export-Csv "$dir\RAMHardware.csv" -NoTypeInformation}catch{Status 'SKIP' "RAM inventory: $_"}
 $o=Get-CimInstance Win32_OperatingSystem
 $h=[pscustomobject]@{BootTime=$o.LastBootUpTime;UptimeHours=[math]::Round(((Get-Date)-$o.LastBootUpTime).TotalHours,2);LogicalCPU=[Environment]::ProcessorCount;Recommendation=if($o.TotalVisibleMemorySize -lt 6MB){'Consider 8 GB or more RAM if hardware supports it'}else{'Review workload and memory pressure'}}
 $h | Export-Csv "$dir\SystemHealth.csv" -NoTypeInformation;ShowFields $h
}
function AuditDesktop($items){
 $result=@(foreach($r in $items){$cmd=[string]$r.UninstallString;$exe=$null;if($cmd -match '^\s*"([^"\r\n]+\.exe)"'){$exe=$Matches[1]}elseif($cmd -match '^\s*([A-Za-z]:\\[^\r\n]+?\.exe)(?:\s|$)'){$exe=$Matches[1]};$state='UNKNOWN';if($exe){$exe=[Environment]::ExpandEnvironmentVariables($exe);$state=if(Test-Path -LiteralPath $exe -PathType Leaf){'EXISTS'}else{'MISSING - REVIEW ONLY'}};[pscustomobject]@{Name=$r.DisplayName;RegistryPath=$r.PSPath;Uninstaller=$exe;State=$state;QuietCommandPresent=[bool]$r.QuietUninstallString;MSI=$r.WindowsInstaller}})
 $result | Export-Csv "$dir\UninstallerAudit.csv" -NoTypeInformation
}

function SampleMemory($tag){
 $samples=@(1..5 | ForEach-Object {$m=Get-CimInstance Win32_PerfFormattedData_PerfOS_Memory; [pscustomobject]@{Time=Get-Date;AvailableMB=$m.AvailableMBytes;CommittedMB=[math]::Round($m.CommittedBytes/1MB,2);CommitLimitMB=[math]::Round($m.CommitLimit/1MB,2);PagesInputPerSec=$m.PagesInputPersec};if($_ -lt 5){Start-Sleep 2}})
 $samples | Export-Csv "$dir\Samples_$tag.csv" -NoTypeInformation
}
try {
Section 'RECOVERY PREFLIGHT // BEFORE ANY CHANGES'
$clock=[Diagnostics.Stopwatch]::StartNew()
Memory | Export-Csv "$dir\MemoryBeforeRecovery.csv" -NoTypeInformation
$identity=(Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Cryptography' -Name MachineGuid).MachineGuid
$identity | Set-Content -LiteralPath (Join-Path $backupDir 'MachineGuid.txt') -Encoding ASCII
[pscustomobject]@{Supported=$compression;MemoryCompression=if($compression){[bool](Get-MMAgent).MemoryCompression}else{$false}} | Export-Clixml "$backupDir\PreflightMemory.xml"
Get-CimInstance Win32_ComputerSystem | Select-Object AutomaticManagedPagefile | Export-Clixml "$backupDir\PreflightPagefile.xml"
$policyMap=@{'HKLM:\SOFTWARE\Policies\Microsoft\Edge'=@('StartupBoostEnabled','BackgroundModeEnabled');'HKLM:\SOFTWARE\Policies\Microsoft\Dsh'=@('AllowNewsAndInterests');'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'=@('NoAutoUpdate','NoAutoRebootWithLoggedOnUsers')}
$rows=@(foreach($key in $policyMap.Keys){foreach($name in $policyMap[$key]){$exists=$false;$value=0;if(Test-Path $key){$k=Get-Item $key;if($k.GetValueNames() -contains $name){if($k.GetValueKind($name) -ne 'DWord'){throw "Unexpected policy type: $name"};$exists=$true;$value=$k.GetValue($name)}};[pscustomobject]@{Key=$key;Name=$name;Exists=$exists;Value=$value}}})
$rows | Export-Clixml "$backupDir\PreflightPolicies.xml"
@(Get-CimInstance Win32_PageFileSetting | Select-Object Name,InitialSize,MaximumSize) | Export-Clixml "$backupDir\PreflightPagefileSettings.xml"
$files=@('MachineGuid.txt','PreflightMemory.xml','PreflightPagefile.xml','PreflightPolicies.xml','PreflightPagefileSettings.xml')
$files | ForEach-Object {[pscustomobject]@{Name=$_;Hash=(Get-SODHash -LiteralPath (Join-Path $backupDir $_)).Hash}} | Export-Csv "$backupDir\RecoveryManifest.csv" -NoTypeInformation
$manifest=@(Import-Csv "$backupDir\RecoveryManifest.csv")
if($manifest.Count -ne $files.Count){throw 'Incomplete recovery manifest'}
foreach($name in $files){$entry=@($manifest | Where-Object Name -eq $name);if($entry.Count -ne 1 -or (Get-SODHash -LiteralPath (Join-Path $backupDir $name)).Hash -ne $entry[0].Hash){throw "Recovery verification failed: $name"}}
$memCheck=Import-Clixml "$backupDir\PreflightMemory.xml";$pageCheck=Import-Clixml "$backupDir\PreflightPagefile.xml";$policyCheck=@(Import-Clixml "$backupDir\PreflightPolicies.xml")
if($memCheck.MemoryCompression -isnot [bool] -or $pageCheck.AutomaticManagedPagefile -isnot [bool] -or $policyCheck.Count -ne 5){throw 'Recovery dry run failed'}
Status 'OK' 'Recovery manifest verified; snapshot dry run passed'
Section 'WINDOWS SYSTEM RESTORE // REQUIRED RECOVERY GATE'
$rpDescription='SOD V8.3.3 '+$env:SOD_RUN
$rpDrive=$env:SystemDrive+'\'
$rpRecord=[ordered]@{Description=$rpDescription;Drive=$rpDrive;Status='PENDING';SequenceNumber='';CreationTime='';FreeGB='';Detail=''}
try {
 $disk=Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='$env:SystemDrive'"
 if(-not $disk){throw 'System drive information unavailable'}
 $rpRecord.FreeGB=[math]::Round($disk.FreeSpace/1GB,2)
 if($disk.FreeSpace -lt 1GB){throw 'Less than 1 GB free on system drive; restore point not attempted'}
 foreach($cmd in @('Enable-ComputerRestore','Checkpoint-Computer','Get-ComputerRestorePoint')){if(-not (Get-Command $cmd -ErrorAction SilentlyContinue)){throw "Missing cmdlet: $cmd"}}
 Enable-ComputerRestore -Drive $rpDrive -ErrorAction Stop
 $old=@(Get-ComputerRestorePoint -ErrorAction Stop | Where-Object {$_})
 $oldIds=@($old | ForEach-Object {$_.SequenceNumber})
 $freqKey='HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore'
 $freqName='SystemRestorePointCreationFrequency'
 $fk=Get-Item -LiteralPath $freqKey
 $had=$fk.GetValueNames() -contains $freqName
 $oldFreq=if($had){$fk.GetValue($freqName)}else{0}
 if($had -and $fk.GetValueKind($freqName) -ne 'DWord'){throw 'Unexpected restore frequency registry type'}
 [pscustomobject]@{Exists=$had;Value=$oldFreq} | Export-Clixml "$backupDir\RestoreFrequencyBefore.xml"
 $rpClock=[Diagnostics.Stopwatch]::StartNew()
 try {
  New-ItemProperty -LiteralPath $freqKey -Name $freqName -PropertyType DWord -Value 0 -Force | Out-Null
  Write-Host ' [WORKING] Creating restore point; please wait...' -ForegroundColor Cyan
  Checkpoint-Computer -Description $rpDescription -RestorePointType MODIFY_SETTINGS -ErrorAction Stop
 } finally {
  if($had){New-ItemProperty -LiteralPath $freqKey -Name $freqName -PropertyType DWord -Value $oldFreq -Force | Out-Null}
  else{if((Get-Item -LiteralPath $freqKey).GetValueNames() -contains $freqName){Remove-ItemProperty -LiteralPath $freqKey -Name $freqName -ErrorAction Stop}}
  Status 'OK' 'Restore frequency returned to original configuration'
 }
 Status 'OK' ('Restore creation seconds: '+[math]::Round($rpClock.Elapsed.TotalSeconds,1))
 $verified=$null
 for($attempt=0;$attempt -lt 6;$attempt++){
  $verified=Get-ComputerRestorePoint -ErrorAction Stop | Where-Object {$_.Description -eq $rpDescription -and $_.SequenceNumber -notin $oldIds} | Sort-Object SequenceNumber -Descending | Select-Object -First 1
  if($verified){break};Start-Sleep -Seconds 2
 }
 if(-not $verified){throw 'No new matching restore point verified. Windows may enforce its 24-hour creation limit. No optimization performed.'}
 $rpRecord.Status='VERIFIED';$rpRecord.SequenceNumber=$verified.SequenceNumber;$rpRecord.CreationTime=[string]$verified.CreationTime
 $rpRecord.Detail='New restore point verified by description and sequence number'
 Status 'OK' ('System restore point verified: '+$verified.SequenceNumber+' | '+$rpDescription)
}catch{
 $rpRecord.Status='FAILED';$rpRecord.Detail=$_.Exception.Message
 Status 'FAILED' ('System restore gate: '+$rpRecord.Detail)
 throw 'Required Windows restore point unavailable. Optimization aborted; configuration backup retained.'
}finally{
 [pscustomobject]$rpRecord | Export-Csv (Join-Path $backupDir 'SystemRestorePoint.csv') -NoTypeInformation
 [pscustomobject]$rpRecord | Export-Csv (Join-Path $dir 'SystemRestorePoint.csv') -NoTypeInformation
}
Memory | Export-Csv "$dir\MemoryAfterRecovery.csv" -NoTypeInformation
HealthReport Before
try {$browser=Get-ItemProperty 'HKCU:\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\https\UserChoice' -ErrorAction Stop | Select-Object ProgId; $browser | Export-Csv "$dir\DefaultBrowser.csv" -NoTypeInformation; Write-Host ('Default HTTPS browser: '+$browser.ProgId)}catch{Write-Host 'Default browser not available'}

Section 'ENGINE ONLINE // BASELINE MEMORY'
$hw=Get-CimInstance Win32_ComputerSystem; $os=Get-CimInstance Win32_OperatingSystem; ShowFields ($hw | Select-Object Manufacturer,Model,@{n='PhysicalRAM_GB';e={[math]::Round($_.TotalPhysicalMemory/1GB,2)}}); ShowFields ($os | Select-Object Caption,Version,BuildNumber,OSArchitecture); ShowFields ([pscustomobject]@{PowerShell=[string]$PSVersionTable.PSVersion}); Write-Host ('Memory profile: '+$(if($hw.TotalPhysicalMemory -lt 6GB){'LOW MEMORY'}elseif($hw.TotalPhysicalMemory -lt 12GB){'BALANCED'}else{'STANDARD'})); SampleMemory Before
$before=Memory;ShowMemory $before;$before | Export-Csv "$dir\MemoryBefore.csv" -NoTypeInformation
Section 'PROCESS SCAN // TOP PRIVATE WORKING SET'
ProcessReport Before
Section 'APPLICATION INVENTORY // CLASSIFICATION'
$a=@();$p=@();try{$a=@(Get-AppxPackage -AllUsers -ErrorAction Stop)}catch{Status 'MANUAL' ('Appx inventory unavailable: '+$_.Exception.Message)};try{$p=@(Get-AppxProvisionedPackage -Online -ErrorAction Stop)}catch{Status 'MANUAL' ('Provisioning inventory unavailable: '+$_.Exception.Message)};$d=@(Desktop)
$a | Select-Object Name,PackageFullName,NonRemovable,IsFramework | Export-Csv "$dir\AppxBefore.csv" -NoTypeInformation
$p | Select-Object DisplayName,PackageName | Export-Csv "$dir\ProvisionedBefore.csv" -NoTypeInformation
$d | Select-Object DisplayName,DisplayVersion,Publisher,UninstallString | Export-Csv "$dir\DesktopBefore.csv" -NoTypeInformation
$plan=@(foreach($x in $a){[pscustomobject]@{Kind='Appx';Name=$x.Name;Id=$x.PackageFullName;Status=(Classify $x.Name 'Appx' ($x.NonRemovable -or $x.IsFramework -or $x.IsResourcePackage))}};foreach($x in $p){[pscustomobject]@{Kind='Provisioned';Name=$x.DisplayName;Id=$x.PackageName;Status=(Classify $x.DisplayName 'Provisioned' ($x.DisplayName -match '^Microsoft\.(VCLibs|NET\.Native|UI\.Xaml|WindowsAppRuntime|SecHealthUI)(\.|$)'))}};foreach($x in $d){[pscustomobject]@{Kind='Desktop';Name=$x.DisplayName;Id=$x.PSPath;Status=(Classify $x.DisplayName 'Desktop' ($x.SystemComponent -eq 1))}})
$plan | Export-Csv "$dir\Classification.csv" -NoTypeInformation
AuditDesktop $d
ShowClassification $plan; ShowRows @($plan | Where-Object Status -in @('BLOATWARE','OPTIONAL','REVIEW') | Sort-Object Kind,Name -Unique) @('Kind','Name','Status')
$targets=@($plan | Where-Object Status -eq 'BLOATWARE');Write-Host "Targets: $($targets.Count) entries"
if(-not $Apply -and -not $Optimize -and -not $CleanTemp -and -not $BackgroundOnly -and -not $StartupOnly -and -not $Benchmark){Write-Host 'AUDIT ONLY. Use -Apply to uninstall or -OptimizeOnly to optimize.';return}
if($Apply){ShowRows $targets @('Kind','Name'); Write-Host "Automatic mode: approved bloatware list only."}
if($Optimize -or $BackgroundOnly -or $StartupOnly){OptimizeOffice}
if($Apply -and $Optimize){ControlWindowsUpdate}
if($Apply){
Section 'BLOATWARE REMOVAL // VERIFIED TARGETS'
# Refresh inventory before each removal; process provisioning before registered packages.
foreach($x in @($targets | Sort-Object @{Expression={if($_.Kind -eq 'Provisioned'){0}elseif($_.Kind -eq 'Appx'){1}else{2}}})){
 try {
  if($x.Kind -in @('Provisioned','Appx') -and (-not $modern -or -not $appxAll)){Status 'MANUAL' ($x.Name+' | legacy Appx removal not attempted');continue}
  if($x.Kind -eq 'Provisioned'){
   if(-not (Get-AppxProvisionedPackage -Online | Where-Object PackageName -eq $x.Id)){Status 'SKIP' ($x.Name+' | already absent');continue}
   try {Remove-AppxProvisionedPackage -Online -PackageName $x.Id -ErrorAction Stop | Out-Null} catch {if(Get-AppxProvisionedPackage -Online | Where-Object PackageName -eq $x.Id){throw}}
   if(Get-AppxProvisionedPackage -Online | Where-Object PackageName -eq $x.Id){throw 'Package still provisioned'}
  } elseif($x.Kind -eq 'Appx'){
   $pkg=Get-AppxPackage -AllUsers | Where-Object PackageFullName -eq $x.Id
   if(-not $pkg){Status 'SKIP' ($x.Name+' | already absent');continue}
   if($pkg.NonRemovable -or $pkg.IsFramework -or $pkg.IsResourcePackage){Status 'SKIP' ($x.Name+' | protected package');continue}
   try {Remove-AppxPackage -Package $x.Id -AllUsers -ErrorAction Stop} catch {if(Get-AppxPackage -AllUsers | Where-Object PackageFullName -eq $x.Id){throw}}
   if(Get-AppxPackage -AllUsers | Where-Object PackageFullName -eq $x.Id){Status 'MANUAL' ($x.Name+' | still registered; check after restart');continue}
  } elseif($x.Kind -eq 'Desktop'){
   if(-not (Test-Path -LiteralPath $x.Id)){Status 'SKIP' ($x.Name+' | already absent');continue}
   $r=Get-ItemProperty -LiteralPath $x.Id
   if($r.DisplayName -ne $x.Name -or $r.SystemComponent -eq 1){Status 'MANUAL' ($x.Name+' | registry entry changed');continue}
   if($x.Name -eq 'Microsoft OneDrive'){
    if(-not $modern){Status 'MANUAL' 'Legacy OneDrive integration preserved';continue}
    $setup=@((Join-Path $env:SystemRoot 'SysWOW64\OneDriveSetup.exe'),(Join-Path $env:SystemRoot 'System32\OneDriveSetup.exe')) | Where-Object {Test-Path -LiteralPath $_ -PathType Leaf} | Where-Object {$sig=Get-AuthenticodeSignature -LiteralPath $_; $sig.Status -eq 'Valid' -and $sig.SignerCertificate.Subject -match 'Microsoft Corporation'} | Select-Object -First 1
    if(-not $setup){Status 'MANUAL' 'OneDrive: trusted Windows setup not found';continue}
    $proc=Start-Process -FilePath $setup -ArgumentList '/uninstall' -PassThru
    if(-not $proc.WaitForExit(120000)){Status 'MANUAL' 'OneDrive uninstaller still running; remaining removals skipped';break}
    if(Test-Path -LiteralPath $x.Id){Status 'MANUAL' ('OneDrive still registered; exit '+$proc.ExitCode+' (0x'+$proc.ExitCode.ToString('X8')+'); check installed user and Settings > Apps');continue}
    Status 'REMOVED' 'Desktop | Microsoft OneDrive | verified absent';continue
   }
   if($x.Name -match $browserPattern -and $r.WindowsInstaller -ne 1){
    Status 'MANUAL' ($x.Name+' | EXE browser uninstall requires vendor Settings; no arbitrary registry command executed');continue

   }
   if($r.WindowsInstaller -ne 1 -or $r.PSChildName -notmatch '^\{[0-9A-Fa-f]{8}-(?:[0-9A-Fa-f]{4}-){3}[0-9A-Fa-f]{12}\}$'){Status 'MANUAL' ($x.Name+' | non-MSI: use Settings or appwiz.cpl');continue}
   if($x.Name -eq 'Microsoft Teams Meeting Add-in for Microsoft Office'){
    try{$installer=New-Object -ComObject WindowsInstaller.Installer; $collection=$installer.ProductsEx($r.PSChildName,'s-1-1-0',7); $contexts=@(foreach($item in $collection){if($item.ProductCode){[pscustomobject]@{ProductCode=$item.ProductCode;Context=[int]$item.Context;UserSid=$item.UserSid}}}); $contexts | Export-Csv "$dir\TeamsMSIContexts.csv" -NoTypeInformation; ShowRows $contexts @('ProductCode','Context','UserSid'); if($contexts.Count -eq 0){Status 'MANUAL' 'Teams add-in: MSI product not registered in enumerated contexts';continue}; $sid=[Security.Principal.WindowsIdentity]::GetCurrent().User.Value; if(-not @($contexts | Where-Object {$_.Context -eq 4 -or $_.UserSid -eq $sid}).Count){Status 'MANUAL' 'Teams add-in belongs to another user; uninstall in that user context';continue}}catch{Status 'MANUAL' ('Teams MSI context check: '+$_.Exception.Message);continue}
   }
   $proc=Start-Process "$env:SystemRoot\System32\msiexec.exe" -ArgumentList "/x $($r.PSChildName) /passive /norestart" -PassThru
   if(-not $proc.WaitForExit(120000)){Status 'MANUAL' ($x.Name+' | MSI still running; remaining removals skipped');break}
   if($proc.ExitCode -eq 3010){$script:restart=$true}
   if($proc.ExitCode -notin @(0,3010,1605,1614)){throw "MSI exit code $($proc.ExitCode)"}
   if(Test-Path -LiteralPath $x.Id){Status 'MANUAL' ($x.Name+' | MSI '+$proc.ExitCode+'; still listed, check installation context or restart');continue}
  } else {throw 'Unknown target type'}
  Status 'REMOVED' ($x.Kind+' | '+$x.Name+' | verified absent')
 } catch {Status 'FAILED' ($x.Kind+' | '+$x.Name+' | '+$_.Exception.Message)}
}
}
if($CleanTemp){
 Section 'TEMPORARY FILE CLEANUP'
 $bytes=0L; $count=0
 foreach($root in @($env:TEMP,(Join-Path $env:SystemRoot 'Temp'),(Join-Path $env:LOCALAPPDATA 'D3DSCache')) | Select-Object -Unique){
  if(-not $root -or -not (Test-Path -LiteralPath $root -PathType Container)){continue}
  $folder=Get-Item -LiteralPath $root
  if($folder.Attributes -band [IO.FileAttributes]::ReparsePoint){continue}
  foreach($file in Get-ChildItem -LiteralPath $root -File -ErrorAction SilentlyContinue){
   if($file.LastWriteTime -gt (Get-Date).AddDays(-7) -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)){continue}
   try{$size=$file.Length;Remove-Item -LiteralPath $file.FullName -ErrorAction Stop;$bytes+=$size;$count++}catch{Status 'SKIP' $file.FullName}
  }
 }
 Status 'OK' ("Temp files removed: $count; MB: "+[math]::Round($bytes/1MB,2))
}
foreach($remaining in @(20,15,10,5)){Write-Host (' [WAIT] Background settling: {0}s remaining' -f $remaining) -ForegroundColor DarkGray; Start-Sleep -Seconds 5}
SampleMemory After
Section 'POST-OPTIMIZATION // PROCESS SCAN'
ProcessReport After
try {Get-AppxPackage -AllUsers | Select-Object Name,PackageFullName | Export-Csv "$dir\AppxAfter.csv" -NoTypeInformation}catch{Status 'MANUAL' 'Appx final inventory unavailable'}
try {Get-AppxProvisionedPackage -Online | Select-Object DisplayName,PackageName | Export-Csv "$dir\ProvisionedAfter.csv" -NoTypeInformation}catch{Status 'MANUAL' 'Provisioned final inventory unavailable'}
Desktop | Select-Object DisplayName,DisplayVersion | Export-Csv "$dir\DesktopAfter.csv" -NoTypeInformation
HealthReport After
Section 'FINAL MEMORY SNAPSHOT'
$after=Memory;ShowMemory $after;$after | Export-Csv "$dir\MemoryAfter.csv" -NoTypeInformation
Section 'MISSION REPORT // VERIFIED RESULTS'
$uniqueRemoved=@($script:events | Where-Object Status -eq 'REMOVED' | ForEach-Object {($_.Detail -split ' \| ')[1]} | Sort-Object -Unique)
Write-Host "Unique application names with verified removal events: $($uniqueRemoved.Count)"
Write-Host (' REMOVED : {0}' -f $script:removed) -ForegroundColor Green
Write-Host (' MANUAL  : {0}' -f $script:manual) -ForegroundColor $(if($script:manual){'Yellow'}else{'Green'})
Write-Host (' FAILED  : {0}' -f $script:failures) -ForegroundColor $(if($script:failures){'Red'}else{'Green'})
Write-Host (' RESTART : {0}' -f $script:restart) -ForegroundColor $(if($script:restart){'Yellow'}else{'Green'})
Write-Host (' RAM baseline: {0:N2}% | Engine active: {1:N2}%' -f $before.UsagePercent,$after.UsagePercent) -ForegroundColor Cyan
}finally{
 $script:events | Export-Csv "$logDir\Events.csv" -NoTypeInformation
 $parts=@('<h1>Smart Office Debloat V8.3.3</h1><p>Dev by Rizki Alam Ramdhani</p>');foreach($report in @('MemoryBeforeRecovery','MemoryAfterRecovery','MemoryBefore','MemoryAfter','Disk_Before','Disk_After','SystemHealth','Compatibility','SystemRestorePoint','StorageHealth','RAMHardware','DefaultBrowser','TopCPU_After')){if(Test-Path "$dir\$report.csv"){$parts+= '<h2>'+ $report +'</h2>'; $parts+= (Import-Csv "$dir\$report.csv" | ConvertTo-Html -Fragment)}};$parts+='<h2>Events</h2>'; $parts+=($script:events | ConvertTo-Html -Fragment); ConvertTo-Html -Title 'Smart Office Debloat V8.3.3' -Body ($parts -join "`n") | Set-Content "$dir\Final_Report.html" -Encoding UTF8
 Stop-Transcript | Out-Null
}
Write-Host ('Elapsed engine seconds: '+[math]::Round($clock.Elapsed.TotalSeconds,1))
if($script:failures -gt 0){$env:SOD_RESULT='2'}
elseif($script:manual -gt 0 -or $script:restart){$env:SOD_RESULT='3'}
else{$env:SOD_RESULT='0'}
:SOD_EMBEDDED_RESTORE
@echo off
setlocal DisableDelayedExpansion
title SMART OFFICE DEBLOAT - RESTORE V8.3.3 - Dev by Rizki Alam Ramdhani
color 07
fltmc >nul 2>&1
if errorlevel 1 (echo Run as administrator. & pause & exit /b 1)
set "SOD_RESTORE_SELF=%~f0"
set "SOD_RESTORE_ROOT=%~dp0SmartOfficeDebloat"
powershell.exe -NoProfile -Command "$ErrorActionPreference='Stop';try{$l=[IO.File]::ReadAllLines($env:SOD_RESTORE_SELF);$i=[Array]::IndexOf($l,':RESTORE_ENGINE');if($i -lt 0){throw 'Missing engine'};& ([scriptblock]::Create(($l[($i+1)..($l.Length-1)] -join [Environment]::NewLine)));exit $global:RestoreCode}catch{Write-Host $_ -ForegroundColor Red;exit 1}"
set "RC=%errorlevel%"
echo Restore exit code: %RC%
pause
exit /b %RC%
:RESTORE_ENGINE
$ErrorActionPreference='Stop'
function Get-SODHash([string]$LiteralPath){
 $sha=[Security.Cryptography.SHA256]::Create(); $stream=$null
 try {$stream=[IO.File]::OpenRead($LiteralPath); [pscustomobject]@{Hash=([BitConverter]::ToString($sha.ComputeHash($stream))).Replace('-','')}} finally {if($stream){$stream.Dispose()};$sha.Dispose()}
}
$global:RestoreCode=1
$root=$env:SOD_RESTORE_ROOT
$folders=@(Get-ChildItem (Join-Path $root 'Backup') -Directory | Where-Object {Test-Path (Join-Path $_.FullName 'RecoveryManifest.csv')} | Sort-Object Name -Descending)
if(!$folders.Count){throw 'No backup folders found beside CMD'}
Write-Host 'SMART OFFICE DEBLOAT RESTORE // Dev by Rizki Alam Ramdhani' -ForegroundColor Cyan
for($i=0;$i -lt $folders.Count;$i++){Write-Host ('[{0}] {1}' -f ($i+1),$folders[$i].Name)}
$n=0
if(-not [int]::TryParse((Read-Host 'Select backup number (0 cancels)'),[ref]$n) -or $n -lt 1 -or $n -gt $folders.Count){$global:RestoreCode=0;return}
$b=$folders[$n-1].FullName
Write-Host "Selected: $b"
$expected=@('MachineGuid.txt','PreflightMemory.xml','PreflightPagefile.xml','PreflightPolicies.xml','PreflightPagefileSettings.xml')
$manifest=@(Import-Csv (Join-Path $b 'RecoveryManifest.csv'))
if($manifest.Count -ne $expected.Count){throw 'Invalid recovery manifest'}
foreach($name in $expected){$entry=@($manifest | Where-Object Name -eq $name);if($entry.Count -ne 1 -or (Get-SODHash -LiteralPath (Join-Path $b $name)).Hash -ne $entry[0].Hash){throw "Backup integrity check failed: $name"}}
if((Get-Content -LiteralPath (Join-Path $b 'MachineGuid.txt') -Raw).Trim() -ne (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Cryptography' -Name MachineGuid).MachineGuid){throw 'Backup belongs to another Windows installation'}
$mem=Import-Clixml (Join-Path $b 'PreflightMemory.xml');$page=Import-Clixml (Join-Path $b 'PreflightPagefile.xml');$pol=@(Import-Clixml (Join-Path $b 'PreflightPolicies.xml'))
$allowed=@{'HKLM:\SOFTWARE\Policies\Microsoft\Edge'=@('StartupBoostEnabled','BackgroundModeEnabled');'HKLM:\SOFTWARE\Policies\Microsoft\Dsh'=@('AllowNewsAndInterests');'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU'=@('NoAutoUpdate','NoAutoRebootWithLoggedOnUsers')}
if($mem.MemoryCompression -isnot [bool] -or $page.AutomaticManagedPagefile -isnot [bool] -or $pol.Count -ne 5){throw 'Invalid recovery data'}
foreach($key in $allowed.Keys){foreach($name in $allowed[$key]){$r=@($pol | Where-Object {$_.Key -eq $key -and $_.Name -eq $name});if($r.Count -ne 1 -or $r[0].Exists -isnot [bool] -or $r[0].Value -isnot [int]){throw 'Invalid policy snapshot'}}}
Write-Host '[OK] Backup integrity and Windows installation verified'
Write-Host ('Memory compression: '+$mem.MemoryCompression+'; Automatic pagefile: '+$page.AutomaticManagedPagefile)
$pol | Format-Table Key,Name,Exists,Value -AutoSize | Out-Host
Write-Host 'Preview only so far. Type RESTORE to apply; any other input exits.'

Write-Host 'Use only backups from this computer. Removed apps and deleted files cannot be restored.' -ForegroundColor Yellow
if((Read-Host 'Type RESTORE to confirm') -cne 'RESTORE'){$global:RestoreCode=0;return}
$log=Join-Path $root ('Logs\Restore-'+(Get-Date -Format yyyyMMdd-HHmmss)+'-'+$PID)
New-Item -ItemType Directory -Path $log -Force | Out-Null
Start-Transcript -Path (Join-Path $log 'Restore.log') | Out-Null
$script:issues=0
function Step($name,[scriptblock]$action){try{& $action;Write-Host "[OK] $name" -ForegroundColor Green}catch{$script:issues++;Write-Host "[MANUAL/FAILED] $name : $_" -ForegroundColor Yellow}}
function SetPolicy($key,$name,$exists,$value){
 if(Test-Path $key){$old=Get-Item $key; if($old.GetValueNames() -contains $name){[pscustomobject]@{Key=$key;Name=$name;Value=$old.GetValue($name);Type=$old.GetValueKind($name).ToString()} | Export-Clixml (Join-Path $log ($name+'-Before.xml'))}}
 if($exists){if(!(Test-Path $key)){New-Item $key -Force | Out-Null};New-ItemProperty $key -Name $name -Value ([int]$value) -PropertyType DWord -Force | Out-Null;if((Get-ItemProperty $key -Name $name).$name -ne [int]$value){throw 'Verification failed'}}else{if((Test-Path $key) -and ((Get-Item $key).GetValueNames() -contains $name)){Remove-ItemProperty $key -Name $name};if((Test-Path $key) -and ((Get-Item $key).GetValueNames() -contains $name)){throw 'Verification failed'}}
}
try{
 Step 'Memory compression' { $p=Import-Clixml (Join-Path $b 'PreflightMemory.xml');if($p.Supported -eq $false){Write-Host 'Not supported on original OS; skipped';return};if($p.MemoryCompression -isnot [bool]){throw 'Invalid backup'};Get-MMAgent | Export-Clixml (Join-Path $log 'MMAgentBefore.xml');if($p.MemoryCompression){Enable-MMAgent -MemoryCompression}else{Disable-MMAgent -MemoryCompression};if((Get-MMAgent).MemoryCompression -ne $p.MemoryCompression){throw 'Verification failed'} }
 Step 'Pagefile' { $p=Import-Clixml (Join-Path $b 'PreflightPagefile.xml');if($p.AutomaticManagedPagefile -isnot [bool]){throw 'Invalid backup'};$cs=Get-CimInstance Win32_ComputerSystem;$cs | Select-Object AutomaticManagedPagefile | Export-Clixml (Join-Path $log 'PagefileBefore.xml');Get-CimInstance Win32_PageFileSetting | Export-Clixml (Join-Path $log 'PagefileSettingsBefore.xml');if(!$p.AutomaticManagedPagefile){throw 'Original pagefile was manual. Review original backup PreflightPagefileSettings.xml and restore sizes manually in sysdm.cpl'};Set-CimInstance -InputObject $cs -Property @{AutomaticManagedPagefile=$true};if(!(Get-CimInstance Win32_ComputerSystem).AutomaticManagedPagefile){throw 'Verification failed'} }
 Step 'Edge, Widgets and Windows Update policies' {foreach($r in $pol){SetPolicy $r.Key $r.Name $r.Exists $r.Value}}
 Write-Host '[MANUAL] Startup backups are full Run-key exports. Review only MicrosoftPCManager, MSPCManager, OneDrive and Nearby Share entries before restoring. Do not import the whole key blindly.' -ForegroundColor Yellow
 Write-Host 'Removed applications require reinstalling from original trusted installers or Microsoft Store.'
 Write-Host 'Restart manually during maintenance if required.'
 $global:RestoreCode=3 # Manual startup/app recovery remains outside this engine.
 if($script:issues){$global:RestoreCode=2}
 if($script:issues){Write-Host "Issues: $script:issues"}
 Write-Host "Log: $log"
}finally{Stop-Transcript | Out-Null}
