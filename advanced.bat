@echo off
setlocal

:: --- User input folder sumber ---
echo Masukkan folder sumber backup (contoh: C:\DataSumber):
set /p sumber=

:: Tentukan folder tujuan backup
set tujuan=%USERPROFILE%\Desktop\BackupDestination

:: Membuat folder tujuan jika belum ada
if not exist "%tujuan%" mkdir "%tujuan%"

echo.
echo Memulai backup incremental dari %sumber% ke %tujuan%
echo.

:: Incremental backup dengan robocopy: 
:: /E copy subfolder, /XO skip file lama agar hanya file baru/ubah dicopy, overwrite tanpa konfirmasi
robocopy "%sumber%" "%tujuan%" *.pdf *.docx /E /XO /NFL /NDL /NJH /NJS /NP

if %errorlevel% GEQ 8 (
    echo Backup gagal atau error terjadi.
) else (
    echo Backup selesai dengan sukses.
)

:: --- Email notifikasi (optional) ---
echo Mengirim notifikasi email...

powershell -Command "Send-MailMessage -From 'piieeerrrr@gmail.com' -To 'sisforb25@gmail.com' -Subject 'Backup Selesai' -Body 'Backup incremental folder %sumber% telah selesai dengan sukses.' -SmtpServer 'smtp.gmail.com' -Credential (Get-Credential) -UseSsl -Port 587"
echo
echo Selesai.
pause