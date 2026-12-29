@echo off
rem ---------------------------------------------------------------------------
rem Board_Live_Browser：ブラウザ重ね描きボード
rem 自動起動の解除用バッチ（登録を解除して、待機中のサーバを停止する）
rem ---------------------------------------------------------------------------

rem ---------------------------------------------------------------------------
rem 実行前の確認
rem ---------------------------------------------------------------------------
echo BLBのサーバの自動起動を解除し、待機を終了します。
echo 開いているBLBのウィンドウは、閉じるまで使えます。
choice /c YN /m "実行しますか"
if errorlevel 2 exit /b

rem ---------------------------------------------------------------------------
rem 登録の解除
rem ---------------------------------------------------------------------------
powershell -NoProfile -Command "$ErrorActionPreference = 'Stop'; $path = Join-Path ([Environment]::GetFolderPath('Startup')) 'BLB_Server.lnk'; if(Test-Path -LiteralPath $path){ Remove-Item -LiteralPath $path }"
if errorlevel 1 (
  echo 解除に失敗しました。
  pause
  exit /b 1
)

rem ---------------------------------------------------------------------------
rem サーバの停止
rem ---------------------------------------------------------------------------
powershell -NoProfile -Command "try{ Invoke-WebRequest -UseBasicParsing -Method Post -Uri 'http://127.0.0.1:8765/stop' -Headers @{'X-BLB'='1'} -TimeoutSec 3 | Out-Null }catch{}"
echo 解除しました。
pause
