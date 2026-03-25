@echo off
echo HDR Image Extract: add_gainmap_dragndrop.bat
echo.
echo Author: William Surya Permana
echo GitHub: https://www.github.com/williamsp/HDR-Image-Extract
echo ----------------------------------------------------------
echo.

copy /b "%~1"+"%~dpn1_gainmap%~x1" "%~dpn1_hdr%~x1"
echo.
pause