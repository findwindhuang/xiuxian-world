@echo off
setlocal
cd /d "%~dp0" || exit /b 1
echo Qingxi Life 1.0 RC8 - restoring the Windows ZIP from 17 local parts
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $zip='Xiuxian-Qingxi-Life-1.0-rc8-Windows-x64.zip'; $all=New-Object System.IO.MemoryStream; foreach($i in 1..17){ $file=Join-Path -Path (Get-Location).Path -ChildPath ('parts/'+$zip+'.'+$i.ToString('000')); $part=[System.IO.File]::ReadAllBytes($file); $all.Write($part,0,$part.Length) }; $all.Position=0; if([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($all)).Replace('-','') -ne 'd28537588aa27922b635030802dc61b91d66d730233532b0a3c69e0514c44d14'){throw 'Verification failed. Please download again.'}; $all.Position=0; $out=[System.IO.File]::Open((Join-Path (Get-Location).Path $zip), [System.IO.FileMode]::CreateNew); try {$all.CopyTo($out)} finally {$out.Dispose();$all.Dispose()}; Write-Host 'Verified. Extract the new ZIP into a new folder before playing.'"
if errorlevel 1 (
  echo Could not restore the ZIP. Check all 17 parts and make sure the output file does not already exist.
  pause
  exit /b 1
)
pause
exit /b 0
