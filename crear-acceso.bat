@echo off
set URL=https://lrcssystems34-prog.github.io/pvv/index.html
powershell -NoProfile -Command "$c=@('ProgramFiles','ProgramFiles(x86)','LocalAppData')|%%{[Environment]::GetEnvironmentVariable($_)+'\Google\Chrome\Application\chrome.exe'}|?{Test-Path $_}|select -First 1; if(!$c){'No se encontro Chrome';exit 1}; $s=(New-Object -ComObject WScript.Shell).CreateShortcut([Environment]::GetFolderPath('Desktop')+'\Punto de Venta.lnk'); $s.TargetPath=$c; $s.Arguments='--app=%URL% --kiosk-printing'; $s.IconLocation='%~dp0icono.ico'; $s.Save()"
echo Listo: icono "Punto de Venta" en el Escritorio (imprime directo, sin ventana de impresion).
pause
