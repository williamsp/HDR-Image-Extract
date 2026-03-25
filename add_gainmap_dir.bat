@echo off
setlocal enabledelayedexpansion
echo HDR Image Extract: add_gainmap_dir.bat
echo.
echo Author: William Surya Permana
echo GitHub: https://www.github.com/williamsp/HDR-Image-Extract
echo ----------------------------------------------------------
echo.

for %%F in (*.jpg) do (
	set "filename=%%~nF"
	echo !filename! | findstr /i "_gainmap _hdr" >nul
	if errorlevel 1 (
		if exist "%%~nF_gainmap%%~xF" (
			copy /b "%%F"+"%%~nF_gainmap%%~xF" "%%~dpnF_hdr%%~xF"
			echo.
		)
	)
)
pause