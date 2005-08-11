rem Por favor NO editar. Este archivo es generado automaticamente. 
cd ..\..\Instalador 
start /w vclub-4-7-1-src.exe /S 
7za a -ttar vclub-4-7-1-src.tar -r vclub-4-7-1-src/* 
7za a -tbzip2 vclub-4-7-1-src.tar.bz2 -r vclub-4-7-1-src.tar 
del vclub-4-7-1-src.tar 
deltree /y vclub-4-7-1-src 
