rem Por favor NO editar. Este archivo es generado automaticamente. 
cd ..\..\Instalador 
start /w vclub-5-0-0-src.exe /S 
7z a -ttar vclub-5-0-0-src.tar -r vclub-5-0-0-src/* 
7z a -tbzip2 vclub-5-0-0-src.tar.bz2 -r vclub-5-0-0-src.tar 
del vclub-5-0-0-src.tar 
deltree /y vclub-5-0-0-src 
rd /s /q vclub-5-0-0-src 
