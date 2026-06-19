@echo off
:: FORCE UTF-8 ENCODING FOR CLEAN ASCII ART AND ANCIENT GLYPH GRAPHICS
chcp 65001 >nul

:: FORCE PATH LOCK TO ROOT STORAGE SPACE
cd /d "E:\"

title KRYPTOMB ENGINE V3 - SOVEREIGN PROFILE
set TARGET_DIR=E:\Kryptomb_Workspace

:menu
cls
color 0C
echo.
echo    ╦╔═╦═╗╦ ╦╔═╗╔╦╗╔═╗╔╦╗╔═╗
echo    ╠╩╗╠╦╝╚╦╝╠═╝ ║ ║ ║║║║╠╩╗
echo    ╩ ╩╩╚═ ╩ ╩   ╩ ╚═╝╩ ╩╩ ╩
echo ===================================================
echo   [!] SOVEREIGN CRYPTOGRAPHIC CORE ONLINE [!]     
echo ===================================================
:: PAGE SYSTEM UPDATE CALL
".\secure_engine.exe" --sync-status
echo ===================================================
echo   [1] FILE OPERATION CENTER (Auto-Selection Matrix)
echo   [2] View Stored PGP Keys Matrix (.key / .asc)
echo   [3] Monitor Real-Time Rolling Transmission [Live]
echo   [4] Verify Workspace Payload Status
echo   [5] Network Crypto Tunnel (WiFi/IP Wrap Module)
echo   [6] Purge Asset Repositories (Nuke / Delete Option)
echo   [7] Exit Terminal
echo ===================================================
echo.

echo Select an option [1-7] (Recommended: 1): 
choice /c 1234567 /n

if errorlevel 7 goto exit_menu
if errorlevel 6 goto nuke_center
if errorlevel 5 goto network_tunnel
if errorlevel 4 goto inspect_payload
if errorlevel 3 goto live_scramble
if errorlevel 2 goto view_pgp_keys
if errorlevel 1 goto file_ops_center

:file_ops_center
cls
echo.
echo ===================================================
echo   KRYPTOMB // FILE OPERATION CENTER (DYNAMIC)
echo ===================================================
".\secure_engine.exe" --sync-status
echo ===================================================
echo   [1] Encrypt standard file or PGP keys
echo   [2] Decrypt a Stored Candidate File
echo   [3] Provision a Brand New Cryptographic Profile
echo   [4] Return to Main Menu
echo ===================================================
echo.
echo Choose action matrix [1-4] (Recommended: 1):
choice /c 1234 /n

if errorlevel 4 goto menu
if errorlevel 3 goto provision_menu
if errorlevel 2 goto run_dynamic_decrypt
if errorlevel 1 goto run_dynamic_encrypt

:run_dynamic_encrypt
cls
".\secure_engine.exe" --interactive-run --action encrypt
if %errorlevel% equ 99 goto provision_menu
pause
goto file_ops_center

:run_dynamic_decrypt
cls
".\secure_engine.exe" --interactive-run --action decrypt
if %errorlevel% equ 99 goto provision_menu
pause
goto file_ops_center

:provision_menu
cls
echo ===================================================
echo   KRYPTOMB // PROVISION NEW CRYPTOGRAPHIC MODULE
echo ===================================================
".\secure_engine.exe" --sync-status
echo ===================================================
echo   [1] Create Pure PGP Keys
echo   [2] Create Pure Rolling Code Vault
echo   [3] Create PGP Keys Bound with Rolling Code Envelope
echo   [4] Return to Main Menu
echo ===================================================
echo.
echo Choose generation layout [1-4] (Recommended: 3):
choice /c 1234 /n

if errorlevel 4 goto menu
if errorlevel 3 goto op_gen_both
if errorlevel 2 goto op_gen_rolling
if errorlevel 1 goto op_gen_pgp

:op_gen_pgp
cls
echo [!] PGP KEY CONFIGURATION
set USERID=sovereign_core
set /p USERID="Enter Identity/Email Signature [Recommended/Default: sovereign_core]: "
echo Select Core Profile: [A (Recommended)]: Ed25519  [B]: RSA (4096)
choice /c AB /n
if errorlevel 2 (set ALGO=rsa) else (set ALGO=ed25519)
".\secure_engine.exe" --gen-key --algo %ALGO% --id "%USERID%" --mode standard
pause
goto file_ops_center

:op_gen_rolling
cls
echo [!] ROLLING CODE VAULT PROVISIONING
set USERID=vault_master
set /p USERID="Enter Target Owner ID [Recommended/Default: vault_master]: "
echo Select Depth: [1]: 32-bit Standard  [2 (Recommended)]: 64-bit Hardened Deep
choice /c 12 /n
if errorlevel 2 (set DEPTH=hardened_deep) else (set DEPTH=standard)
".\secure_engine.exe" --encrypt-payload --target-id "%USERID%" --mode rolling_code --depth %DEPTH%
pause
goto file_ops_center

:op_gen_both
cls
echo [!] BOUND CRYPTO PROFILE GENERATION
set USERID=sovereign_vault
set /p USERID="Enter Identity/Email [Recommended/Default: sovereign_vault]: "
echo Select Core Profile: [A (Recommended)]: Ed25519  [B]: RSA (4096)
choice /c AB /n
if errorlevel 2 (set ALGO=rsa) else (set ALGO=ed25519)
echo Select Depth: [1]: 32-bit Standard  [2 (Recommended)]: 64-bit Hardened Deep
choice /c 12 /n
if errorlevel 2 (set DEPTH=hardened_deep) else (set DEPTH=standard)
".\secure_engine.exe" --gen-key --algo %ALGO% --id "%USERID%" --mode rolling_code --depth %DEPTH%
pause
goto file_ops_center

:view_pgp_keys
cls
echo ===================================================
echo   STORED CRYPTOGRAPHIC KEYS & CERTIFICATES DIRECTORY
echo ===================================================
".\secure_engine.exe" --sync-status
echo ---------------------------------------------------
dir "E:\*.key" "E:\*.asc" "E:\*.pub" "E:\*.pgp" /b /s 2>nul
echo.
echo   === [Workspace Encrypted Payloads] ===
dir "%TARGET_DIR%\*" /b 2>nul
echo ---------------------------------------------------
pause
goto menu

:live_scramble
cls
".\secure_engine.exe" --live-visual-stream
pause
goto menu

:network_tunnel
cls
echo ===================================================
echo   KRYPTOMB // NETWORK CRYPTO TUNNEL (IP/WIFI WRAP)
echo ===================================================
echo Available interfaces:
netsh interface show interface
echo ---------------------------------------------------
echo.
set /p INT_NAME="Enter Interface Name to Wrap (e.g., Wi-Fi): "
echo.
echo Select Layer Profile:
echo [1] Standard Payload Wrap (Symmetric Encryption Encap)
echo [2] Rolling Code Alphabet Wrap (Dynamic Stream Masking)
choice /c 12 /n
if errorlevel 2 (set NET_MODE=rolling) else (set NET_MODE=standard)

cls
echo ===================================================
echo [!] TUNNEL INITIALIZED ON INTERFACE: %INT_NAME%
echo [-] Status: Encrypting Outbound Frames via KRYPTOMB Core
echo Press Ctrl+C to terminate the network wrap tunnel safely.
echo ===================================================
".\secure_engine.exe" --net-wrap --interface "%INT_NAME%" --mode %NET_MODE%
pause
goto menu

:nuke_center
cls
".\secure_engine.exe" --purge-assets
pause
goto menu

:inspect_payload
cls
echo.
echo [-] Current Workspace Payload (%TARGET_DIR%):
".\secure_engine.exe" --sync-status
echo ---------------------------------------------------
dir "%TARGET_DIR%\*" /b 2>nul
echo ---------------------------------------------------
pause
goto menu

:exit_menu
cls
color 07
echo Workspace closed. Sovereign engine standing by.