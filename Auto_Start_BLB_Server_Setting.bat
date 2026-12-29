@echo off
rem ---------------------------------------------------------------------------
rem Board_Live_Browser：ブラウザ重ね描きボード
rem 自動起動の登録用バッチ（サインイン時にサーバを待機させる）
rem 使い方：Auto_Start_BLB_Server_Setting.bat（Chromeを優先）
rem         Auto_Start_BLB_Server_Setting.bat edge（Edgeを優先）
rem ---------------------------------------------------------------------------

rem ---------------------------------------------------------------------------
rem Node.jsの確認
rem ---------------------------------------------------------------------------
where node >nul 2>&1
if errorlevel 1 (
  echo Node.js が見つかりません。Install_Node.bat を実行してください。
  pause
  exit /b 1
)

rem ---------------------------------------------------------------------------
rem 実行前の確認
rem ---------------------------------------------------------------------------
echo BLBのサーバを、Windowsのサインイン時に自動で待機させます。
echo 今すぐ待機も開始します。
choice /c YN /m "実行しますか"
if errorlevel 2 exit /b

rem ---------------------------------------------------------------------------
rem 引数と本体の場所
rem ---------------------------------------------------------------------------
set "BLB_JS=%~dp0Board_Live_Browser.js"
set "BLB_ARG="
if /i "%~1"=="edge" set "BLB_ARG=edge"

rem ---------------------------------------------------------------------------
rem 待機中のサーバを停止（登録し直す場合）
rem ---------------------------------------------------------------------------
powershell -NoProfile -Command "try{ Invoke-WebRequest -UseBasicParsing -Method Post -Uri 'http://127.0.0.1:8765/stop' -Headers @{'X-BLB'='1'} -TimeoutSec 3 | Out-Null; Start-Sleep -Seconds 1 }catch{}"

rem ---------------------------------------------------------------------------
rem ショートカットの作成と待機の開始
rem ---------------------------------------------------------------------------
powershell -NoProfile -Command "$ErrorActionPreference = 'Stop'; $q = [char]34; $js = $env:BLB_JS.Replace('''', ''''''); $a = '-NoProfile -WindowStyle Hidden -Command ' + $q + 'Start-Process -FilePath node -ArgumentList ([char]34 + ''' + $js + ''' + [char]34 + '' server ' + $env:BLB_ARG + ''') -WindowStyle Hidden' + $q; $path = Join-Path ([Environment]::GetFolderPath('Startup')) 'BLB_Server.lnk'; $link = (New-Object -ComObject WScript.Shell).CreateShortcut($path); $link.TargetPath = 'powershell.exe'; $link.Arguments = $a; $link.WindowStyle = 7; $link.Save(); Start-Process $path"
if errorlevel 1 (
  echo 登録に失敗しました。
  pause
  exit /b 1
)

rem ---------------------------------------------------------------------------
rem 待機の確認
rem ---------------------------------------------------------------------------
powershell -NoProfile -Command "foreach($i in 1..10){ Start-Sleep -Seconds 1; try{ $r = Invoke-WebRequest -UseBasicParsing -Method Post -Uri 'http://127.0.0.1:8765/ping' -Headers @{'X-BLB'='1'} -TimeoutSec 2; if($r.Headers['X-BLB'] -eq 'ok'){ exit 0 } }catch{} }; exit 1"
if errorlevel 1 (
  echo 登録しましたが、サーバの待機を確認できませんでした。
) else (
  echo 登録しました。次のURLをブックマークしてください。
  echo http://127.0.0.1:8765/
)
pause
