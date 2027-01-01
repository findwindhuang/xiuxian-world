@echo off
setlocal
cd /d "%~dp0" || exit /b 1
echo Qingxi Life 1.0 RC9 - restoring the Windows ZIP from 18 local parts
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $zip='Xiuxian-Qingxi-Life-1.0-rc9-Windows-x64.zip'; $all=New-Object System.IO.MemoryStream; foreach($i in 1..18){ $file=Join-Path -Path (Get-Location).Path -ChildPath ('parts/'+$zip+'.'+$i.ToString('000')); $part=[System.IO.File]::ReadAllBytes($file); $all.Write($part,0,$part.Length) }; $all.Position=0; if([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($all)).Replace('-','') -ne 'ff074f404b9b5407fc5e0116d555e1dcfdf6fc71e427306561694c228d77b879'){throw 'Verification failed. Please download again.'}; $all.Position=0; $out=[System.IO.File]::Open((Join-Path (Get-Location).Path $zip), [System.IO.FileMode]::CreateNew); try {$all.CopyTo($out)} finally {$out.Dispose();$all.Dispose()}; Write-Host 'Verified. Extract the new ZIP into a new folder before playing.'"
if errorlevel 1 (
  echo Could not restore the ZIP. Check all 18 parts and make sure the output file does not already exist.
  pause
  exit /b 1
)
pause
exit /b 0
