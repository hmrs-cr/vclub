INTRODUCCION
-------------
HM VClub es un sistema libre (Open Source) de base de datos para Vídeo Clubs con el cual puede
almacenar y procesar los datos de clientes, películas, alquileres, clientes morosos, historial 
de alquileres y mucho más. 


COMPILADOR Y HERRAMIENTAS
--------------------------
HM VClub está programado en Delphi 7 profesional y usa las siguientes utilidades:

* NSIS (http://nsis.sourceforge.net/) para crear el programa instalador, el reconstructor
  de la base de datos y como compilador de la copia de respaldo comprimida (backuper.exe).
* HM NIS Edit 2.0.3 (http://hmne.sourceforge.net/) para editar los scripts del NSIS
* StripReloc (http://jrsoftware.org/) y UPX (http://upx.sourceforge.net/) para reducir el 
  tamaño del ejecutable final (hmvclub.exe).
* SynEdit (http://synedit.sourceforge.net/) para el realce de sintaxis del SQL. (opcional)
* ZeosDBO (http://sourceforge.net/projects/zeoslib) para el acceso a MySQL

COMPILANDO
----------

a) Descargando las herramientas:
Antes de compilar VClub en Delphi es recomendable descargar las herramientas mencionadas arriba 
e instalarlas, en el caso de UPX y StripReloc debe colocar los ejecutables (upx.exe y StripReloc.exe)
en algún directorio que se encuentre en el PATH del sistema (como por ejemplo C:\Windows).

b) Instalando componentes de Delphi
Ya con las herramientas instaladas procedemos a instalar los componentes de Delphi que VClub 
usa. Para instalar los componentes solo hay que compilar e instalar el paquete de
diseño .\Fuente\Componentes\CompsVClub.dpk.
NOTA: La instalación de los componentes es opcional, es posible compilar el programa sin 
instalar los componentes adicionales.

c) Compilando con Delphi
Ahora ya esta todo listo para compilar VClub. Abrimos el archivo .\Fuente\hmvclub.dpr en la IDE
de Delphi, ajustamos las opciones de compilación en el archivo Config.inc, cambiamos el código
a nuestro gusto y compilamos. 
NOTA: solo Delphi 7 esta soportado y no podrá compilar el programa en versiones anteriores de 
Delphi. Si desea que el programa se compile en Delphi 5 puede descargar la version 4.3 de VClub.

d) Creando la base de datos: (actualizar esto)
Para crear la base de datos hay que compilar con NSIS el programa que se encarga de esto. Para 
compilarlo haga click derecho sobre el icono del archivo .\Fuente\Recursos\Reconstructor.nsi
y seleccione "Compile NSIS script" o si prefiere puede abrir el archivo con HM NIS Edit y 
compilarlo desde el editor, después de compilado ejecute el programa .\Reconstructor.exe

e) Depurando
Ya con VClub compilado y la base de datos creada es hora de depurar los cambios para asegurarnos
que el programa está libre de errores.

f) Publicando cambios.
No olvide publicar sus modificaciones al programa, si no lo hace estaría violando la licencia
de uso. Si usted a hecho modificaciones debe publicar estas, comuníquese con migo si no tiene
un lugar donde publicar sus cambios o si ya los ha publicado envíeme la dirección en Internet
para yo verlos y tal vez incluirlos en la distribución oficial.

---------------------------------------------------------------------------------------------
NOTA: Por favor no me escriba para contarme que tengo múltiples y garrafales errores de 
ortografía en lo pocos comentarios que hay en código porque eso ya lo sé. Los comentarios
que hay en el código son pocos y los escribo rápido sin revisar si están bien escritos o no.

-------------------------------------
Héctor Mauricio Rodríguez Segura
ranametal at users . sourceforge . net
-------------------------------------

$Id: README.txt,v 1.1 2007/06/20 23:05:26 ranametal Exp $
