@echo off
echo HDR Image Extract: get_gainmap_dir.bat
echo.
echo Author: William Surya Permana
echo GitHub: https://www.github.com/williamsp/HDR-Image-Extract
echo ----------------------------------------------------------
echo.

exiftool.exe -trailer -b -w _gainmaptrail.jpg -ext jpg .
pause