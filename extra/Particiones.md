# Particiones

Los usuarios de Linux afirman que un filesystem es un esquema de programación que se utiliza para organizar y buscar archivos en una partición. A su vez, el sistema de archivos se refiere a todos los archivos de la computadora.

Lo que esto significa es que el filesystem es la estructura que se utiliza para ver, buscar y usar los archivos. Sin embargo, el sistema de archivos son todos los archivos individuales en esa estructura, además del formato de esos archivos.

Hay varias particiones comunes. Los usuarios de Linux con experiencia utilizan una combinación de algunas de estas particiones como un esquema. Esto se realiza cuando saben que usan la instalación de manual para un conjunto específico de usos. Estas particiones específicas permiten que sea más fácil y eficiente.

1. / 		La barra / sola representa la raíz del árbol del filesystem.
2. /bin 	Esto significa binarios y contiene las utilidades fundamentales que necesitan todos los usuarios.
3. /boot 	Contiene todos los archivos que son necesarios para el proceso de arranque.
4. /dev 	Esto representa los dispositivos que contienen los archivos de los dispositivos periféricos y los pseudodispositivos.
5. /etc 	Contiene archivos de configuración de la computadora y sus bases de datos.
6. /home 	Esto contiene todos los directorios de inicio para los usuarios.
7. /lib 	Se trata de las bibliotecas del sistema y tienen archivos como los módulos del kernel y los controladores de dispositivos.
7. /lib64 	Se trata de las bibliotecas del sistema y tienen archivos como los módulos del kernel y los controladores de dispositivos para las computadoras de 64 bits.
8. /media 	Este es el punto de montaje predeterminado para dispositivos extraíbles como unidades USB y reproductores de medios
9. /mnt 	Esto significa montaje y contiene puntos de montaje del filesystem. Se utiliza para varios discos duros, varias particiones, sistemas de archivo de red y CD ROM, y otros.
10. /opt 	Contiene software complementario. Los programas más grandes se pueden instalar aquí en vez de en /usr.
11. /proc 	Esto contiene filesystems virtuales que describen la información de los procesos como archivos.
12. /sbin 	Esto representa los binarios del sistema y contiene las utilidades fundamentales que son necesarias para iniciar, mantener y recuperar la computadora.
13. /root 	Esta es la ubicación de inicio de la raíz del administrador de la computadora. Este directorio principal de cuentas suele ser la raíz de la primera partición.
14. /srv 	Estos son los datos del servidor, que se utilizan para los servicios proporcionados por la computadora.
15. /sys 	Contiene un filesystem virtual sysfs que guarda información relacionada con el sistema operativo del hardware.
16. /tmp 	Este es un lugar para archivos temporales. Los tmpfs que se montan en él o en los scripts durante el inicio, generalmente, eliminan esto en el arranque.
17. /usr 	Esto contiene los archivos ejecutables y los recursos compartidos que no son críticos del sistema.
18. /var 	Esto significa variable y es un lugar para los archivos que están en un estado cambiante. Por ejemplo, el tamaño que aumenta y disminuye.
19. /swap 	La partición de intercambio es donde se extiende la memoria del sistema al dedicar parte del disco duro a esta.