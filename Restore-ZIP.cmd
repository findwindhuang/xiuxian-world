@echo off
setlocal
cd /d "%~dp0" || exit /b 1
echo Qingxi Life 1.0 RC6 - restoring the Windows ZIP from 9 local parts
powershell.exe -NoProfile -NonInteractive -Command "$ErrorActionPreference='Stop'; $zip='Xiuxian-Qingxi-Life-1.0-rc6-Windows-x64.zip'; $all=New-Object System.IO.MemoryStream; foreach($i in 1..9){ $file=Join-Path -Path (Get-Location).Path -ChildPath ('parts/'+$zip+'.00'+$i); $part=[System.IO.File]::ReadAllBytes($file); $all.Write($part,0,$part.Length) }; $all.Position=0; if([BitConverter]::ToString([Security.Cryptography.SHA256]::Create().ComputeHash($all)).Replace('-','') -ne '8c015d1decc99a9c02bcfbdcb251efa11ecbda826094be6614881b1768b3b8b0'){throw 'Verification failed. Please download again.'}; $all.Position=0; $out=[System.IO.File]::Open((Join-Path (Get-Location).Path $zip), [System.IO.FileMode]::CreateNew); try {$all.CopyTo($out)} finally {$out.Dispose();$all.Dispose()}; Write-Host 'Verified. Extract the new ZIP into a new folder before playing.'"
if errorlevel 1 echo Could not restore the ZIP. Check all 9 parts and make sure the output file does not already exist.
pause
